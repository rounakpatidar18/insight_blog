module Ai
  module Metrics
    class WordCount
      def initialize(text)
        @text = text
      end

      def call
        @text.split(/\s+/).count
      end
    end
  end
end
