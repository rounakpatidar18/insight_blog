require "net/http"
require "json"

module Ai
  module Agent
    class ExternalAgent < BaseAgent
      ENDPOINT = "https://router.huggingface.co/hf-inference/models/google/flan-t5-base"

      def analyze(text)
        uri = URI(ENDPOINT)

        request = Net::HTTP::Post.new(uri)
        request["Authorization"] = "Bearer #{ENV.fetch('HUGGING_FACE_API_KEY')}"
        request["Content-Type"] = "application/json"
        request["Accept"] = "application/json"

        request.body = {
          inputs: text,
          parameters: {
            max_new_tokens: 250,
            temperature: 0.7
          }
        }.to_json

        response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
          http.request(request)
        end

        # 🔴 IMPORTANT: Check HTTP status first
        unless response.code.to_i == 200
          raise "HF HTTP #{response.code}: #{response.body}"
        end

        # 🔴 IMPORTANT: Ensure JSON response
        unless response["Content-Type"]&.include?("application/json")
          raise "HF non-JSON response: #{response.body}"
        end

        parsed = JSON.parse(response.body)

        # HF error payload
        if parsed.is_a?(Hash) && parsed["error"]
          raise "HF API error: #{parsed['error']}"
        end

        # Successful generation
        if parsed.is_a?(Array) && parsed.first["generated_text"]
          return { summary: parsed.first["generated_text"] }
        end

        raise "Unexpected HF response format: #{parsed.inspect}"
      rescue StandardError => e
        Rails.logger.error("[AI External ERROR] #{e.message}")
        raise
      end
    end
  end
end
