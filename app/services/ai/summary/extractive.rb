module Ai
  module Summary
    class Extractive
      MAX_SENTENCES = 3

      def initialize(text)
        @text = text
      end

      def call
        sentences = @text.split(/(?<=[.!?])\s+/)
        sentences.first(MAX_SENTENCES).join(" ")
      end
    end
  end
end
