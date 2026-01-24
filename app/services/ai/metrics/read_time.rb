module Ai
  module Metrics
    class ReadTime
      WORDS_PER_MINUTE = 200

      def initialize(text)
        @text = text
      end

      def call
        minutes = (Metrics::WordCount.new(@text).call / WORDS_PER_MINUTE.to_f)
        minutes.ceil
      end
    end
  end
end
