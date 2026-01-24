require "net/http"
require "json"

module Ai
  module Agent
    class ExternalAgent < BaseAgent
      ENDPOINT = "https://api-inference.huggingface.co/models/facebook/bart-large-cnn"

      def analyze(text)
        uri = URI(ENDPOINT)
        request = Net::HTTP::Post.new(uri)
        request["Authorization"] = "Bearer #{ENV.fetch('HUGGING_FACE_API_KEY')}"
        request["Content-Type"] = "application/json"
        request.body = { inputs: text }.to_json

        response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
          http.request(request)
        end

        parsed = JSON.parse(response.body)

        {
          summary: parsed.first["summary_text"]
        }
      rescue StandardError => e
        Rails.logger.error("[AI External] #{e.message}")
        raise
      end
    end
  end
end
