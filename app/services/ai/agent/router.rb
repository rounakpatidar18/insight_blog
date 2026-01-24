module Ai
  module Agent
    class Router
      def initialize(text)
        @text = text
      end

      def analyze
        if external_enabled?
          external_analysis
        else
          ruby_analysis
        end
      rescue StandardError
        ruby_analysis
      end

      private

      def external_enabled?
        Rails.configuration.ai_external_enabled
      end

      def external_analysis
        external = ExternalAgent.new
        result = external.analyze(@text)

        ruby = Ai::ContentAnalyzer.new(@text).call
        ruby.merge(summary: result[:summary])
      end

      def ruby_analysis
        Ai::ContentAnalyzer.new(@text).call
      end
    end
  end
end