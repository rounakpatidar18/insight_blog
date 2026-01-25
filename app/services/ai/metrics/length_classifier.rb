module Ai
  module Metrics
    class LengthClassifier
      def initialize(word_count)
        @word_count = word_count
      end

      def call
        case @word_count
        when 0..300 then "Short"
        when 301..800 then "Medium"
        else "Long"
        end
      end
    end
  end
end
