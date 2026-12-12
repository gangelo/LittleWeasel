# frozen_string_literal: true

require 'spec_helper'

RSpec.describe LittleWeasel::Services::InvalidWordsService do
  before { LittleWeasel.configure { |config| config.max_invalid_words_bytesize = 3 } }

  { below: ['ab', 2, false], at: ['bad', 3, false], above: ['four', 4, true] }.each do |boundary, (word, bytes, exceeded)|
    it "counts bytes #{boundary} the configured limit" do
      result = described_class.new({ 'valid' => true, word => false }).execute

      expect(result.current_invalid_word_bytesize).to eq(bytes)
      expect(result.value_exceeded?).to eq(exceeded)
      expect(result.cache_invalid_words?).to eq(!exceeded)
    end
  end

  it 'counts all cached invalid bytes even after crossing the limit' do
    result = described_class.new({ 'bad' => false, 'worse' => false }).execute

    expect(result.current_invalid_word_bytesize).to eq(8)
    expect(result).to be_value_exceeded
  end

  it 'counts encoded bytes rather than characters' do
    result = described_class.new({ 'é' => false }).execute

    expect(result.current_invalid_word_bytesize).to eq(2)
  end

  it 'recounts a dictionary whose invalid cache exactly filled its limit' do
    manager = LittleWeasel::DictionaryManager.new
    dictionary = manager.create_dictionary_from_memory(
      dictionary_key: LittleWeasel::DictionaryKey.new(language: :en), dictionary_words: ['valid']
    )
    dictionary.word_results('bad')
    dictionary.dictionary_metadata_object.notify(action: :init)

    expect(dictionary.word_results('bad')).to be_word_cached
    expect(dictionary.word_results('new')).not_to be_word_cached
    expect(dictionary.count_invalid_words).to eq(1)
  end

  it 'disables caching without a recount when configured off' do
    LittleWeasel.configure { |config| config.max_invalid_words_bytesize = 0 }
    result = described_class.new({ 'bad' => false }).execute

    expect(result.current_invalid_word_bytesize).to eq(0)
    expect(result).not_to be_cache_invalid_words
  end
end
