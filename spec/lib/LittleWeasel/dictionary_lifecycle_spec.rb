# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Dictionary lifecycle' do
  let(:manager) { LittleWeasel::DictionaryManager.new }
  let(:english_key) { LittleWeasel::DictionaryKey.new(language: :en) }
  let(:french_key) { LittleWeasel::DictionaryKey.new(language: :fr) }

  def create_dictionary(dictionary_key, words = ['hello'])
    manager.create_dictionary_from_memory(dictionary_key: dictionary_key, dictionary_words: words)
  end

  def cache_service(dictionary_key)
    LittleWeasel::Services::DictionaryCacheService.new(
      dictionary_key: dictionary_key, dictionary_cache: manager.dictionary_cache
    )
  end

  it 'preserves unrelated metadata when deleting a dictionary' do
    create_dictionary(english_key)
    french = create_dictionary(french_key, ['bonjour'])
    french_id = cache_service(french_key).dictionary_id
    metadata = manager.dictionary_metadata.fetch(french_id)

    manager.kill_dictionary(dictionary_key: english_key)

    expect(manager.dictionary_metadata.keys).to eq([french_id])
    expect(manager.dictionary_metadata.fetch(french_id)).to equal(metadata)
    expect(french.word_results('bonjour')).to be_success
  end

  context 'with two references to the same dictionary source' do
    let!(:dictionary) { create_dictionary(english_key) }
    let(:dictionary_id) { cache_service(english_key).dictionary_id }

    before do
      dictionary_id
      cache_service(french_key).add_dictionary_source(
        dictionary_source: cache_service(english_key).dictionary_source
      )
    end

    it 'keeps the shared dictionary and metadata until the last reference is removed' do
      metadata = manager.dictionary_metadata.fetch(dictionary_id)
      manager.kill_dictionary(dictionary_key: english_key)

      expect(manager.dictionary_for(dictionary_key: french_key)).to equal(dictionary)
      expect(manager.dictionary_metadata.fetch(dictionary_id)).to equal(metadata)
      expect(dictionary).not_to be_detached
      dictionary.dictionary_metadata_object.notify(action: :refresh)
      expect(manager.dictionary_for(dictionary_key: french_key).word_results('hello')).to be_success
    end

    it 'removes the shared dictionary and metadata when the final reference is removed' do
      manager.kill_dictionary(dictionary_key: english_key)
      manager.kill_dictionary(dictionary_key: french_key)

      expect(manager.dictionary_metadata).to be_empty
      expect(cache_service(french_key)).not_to be_dictionary_reference
      expect(dictionary).to be_detached
      expect(LittleWeasel::Services::DictionaryCacheService.count(dictionary_cache: manager.dictionary_cache)).to eq(0)
    end
  end

  it 'allows creation with the same key after a missing file fails to load' do
    expect do
      manager.create_dictionary_from_file(dictionary_key: english_key, file: dictionary_path_for(file_name: 'missing-audit-dictionary'))
    end.to raise_error(LittleWeasel::Errors::DictionaryFileNotFoundError)

    expect(cache_service(english_key)).not_to be_dictionary_reference
    expect(manager.dictionary_metadata).to be_empty
    expect(create_dictionary(english_key).word_results('hello')).to be_success
  end

  it 'rolls back invalid dictionary contents without changing another dictionary' do
    french = create_dictionary(french_key, ['bonjour'])
    french_id = cache_service(french_key).dictionary_id

    expect do
      manager.create_dictionary_from_memory(dictionary_key: english_key, dictionary_words: nil)
    end.to raise_error(ArgumentError, /dictionary_words is not an Array/)

    expect(cache_service(english_key)).not_to be_dictionary_reference
    expect(manager.dictionary_metadata.keys).to eq([french_id])
    expect(manager.dictionary_for(dictionary_key: french_key)).to equal(french)
    expect(create_dictionary(english_key).word_results('hello')).to be_success
  end

  it 'leaves an existing dictionary intact when duplicate creation fails' do
    dictionary = create_dictionary(english_key)
    dictionary_id = cache_service(english_key).dictionary_id
    metadata = manager.dictionary_metadata.fetch(dictionary_id)

    expect { create_dictionary(english_key, ['replacement']) }.to raise_error(/already exists/)

    expect(manager.dictionary_for(dictionary_key: english_key)).to equal(dictionary)
    expect(manager.dictionary_metadata.fetch(dictionary_id)).to equal(metadata)
    expect(dictionary.word_results('hello')).to be_success
  end

  it 'rolls back partial metadata when a custom observer fails to initialize' do
    french = create_dictionary(french_key, ['bonjour'])
    french_id = cache_service(french_key).dictionary_id
    observer_class = Class.new(LittleWeasel::Metadata::InvalidWordsMetadata) do
      def init(params: nil)
        super
        raise 'observer initialization failed'
      end
    end
    stub_const('FailingAuditObserver', observer_class)
    LittleWeasel.configure { |config| config.metadata_observers = [observer_class] }

    expect { create_dictionary(english_key) }.to raise_error('observer initialization failed')

    expect(cache_service(english_key)).not_to be_dictionary_reference
    expect(manager.dictionary_metadata.keys).to eq([french_id])
    expect(french.word_results('bonjour')).to be_success
    LittleWeasel.configure(&:reset)
    expect(create_dictionary(english_key).word_results('hello')).to be_success
  end

  it 'preserves unrelated metadata when deleting a missing key' do
    french = create_dictionary(french_key, ['bonjour'])
    french_id = cache_service(french_key).dictionary_id

    manager.kill_dictionary(dictionary_key: english_key)

    expect(manager.dictionary_metadata.keys).to eq([french_id])
    expect(french.word_results('bonjour')).to be_success
  end

  it 'preserves a loaded source when creation under a second key fails' do
    file = dictionary_path_for(file_name: 'en-US')
    dictionary = manager.create_dictionary_from_file(dictionary_key: english_key, file: file)
    dictionary_id = cache_service(english_key).dictionary_id
    metadata = manager.dictionary_metadata.fetch(dictionary_id)

    expect do
      manager.create_dictionary_from_file(dictionary_key: french_key, file: file)
    end.to raise_error(ArgumentError, /already exists/)

    expect(cache_service(french_key)).not_to be_dictionary_reference
    expect(manager.dictionary_for(dictionary_key: english_key)).to equal(dictionary)
    expect(manager.dictionary_metadata.fetch(dictionary_id)).to equal(metadata)
  end
end
