module Ai
  class MetricsFacade
    def initialize(text)
      @text = text
    end

    def word_count
      Metrics::WordCount.new(@text).call
    end

    def read_time
      Metrics::ReadTime.new(@text).call
    end

    def length
      Metrics::LengthClassifier.new(word_count).call
    end
  end
end
