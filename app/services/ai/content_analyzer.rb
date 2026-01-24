module Ai
  class ContentAnalyzer
    def initialize(text)
      @text = text.to_s.strip
    end

    def call
      {
        word_count: metrics.word_count,
        read_time: metrics.read_time,
        length: metrics.length,
        summary: summary
      }
    end

    private

    def metrics
      @metrics ||= MetricsFacade.new(@text)
    end

    def summary
      Summary::Extractive.new(@text).call
    end
  end
end
