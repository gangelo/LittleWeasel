# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Preprocessor pipeline' do
  let(:manager) { LittleWeasel::DictionaryManager.new }
  let(:dictionary_key) { LittleWeasel::DictionaryKey.new(language: :en) }
  let(:preprocessors) do
    3.times.map { |order| LittleWeasel::Preprocessors::EnUs::CapitalizePreprocessor.new(order: order) }
  end

  def dictionary_with(stages)
    manager.create_dictionary_from_memory(
      dictionary_key: dictionary_key, dictionary_words: ['Hello'], word_preprocessors: stages
    )
  end

  [0, 1, 2].each do |disabled_index|
    it "preserves the word with disabled stage #{disabled_index}" do
      preprocessors[disabled_index].preprocessor_off!
      result = dictionary_with(preprocessors).word_results('hello')

      expect(result.preprocessed_word).to eq('Hello')
      expect(result).to be_success
      expect(result.preprocessed_words.preprocessed_words[disabled_index]).not_to be_preprocessed
    end
  end

  it 'reports no preprocessing when all stages are disabled' do
    preprocessors.each(&:preprocessor_off!)
    dictionary = dictionary_with(preprocessors)
    result = dictionary.word_results('Hello')

    expect(result.preprocessed_word).to be_nil
    expect(result.preprocessed_words).not_to be_preprocessed
    expect(result).to be_success
    expect(dictionary.preprocessed_word(word: 'Hello')).to be_nil
  end

  it 'preserves a previous transformation through a nonmatching custom stage' do
    custom_class = Class.new(LittleWeasel::Preprocessors::WordPreprocessor) do
      def self.preprocess?(_word) = false
      def self.preprocess(_word) = [false, nil]
    end
    stub_const('NonmatchingAuditPreprocessor', custom_class)
    stages = [preprocessors.first, custom_class.new(order: 1)]
    result = dictionary_with(stages).word_results('hello')

    expect(result.preprocessed_word).to eq('Hello')
    expect(result).to be_success
  end

  it 'uses the last applied result when processors have equal order' do
    custom_class = Class.new(LittleWeasel::Preprocessors::WordPreprocessor) do
      def self.preprocess(word) = [true, "#{word}!"]
    end
    stub_const('SuffixAuditPreprocessor', custom_class)
    dictionary = dictionary_with([preprocessors.first, custom_class.new(order: 0)])

    expect(dictionary.preprocess(word: 'hello').preprocessed_word).to eq('Hello!')
    expect(dictionary.preprocessed_word(word: 'hello')).to eq('Hello!')
  end
end
