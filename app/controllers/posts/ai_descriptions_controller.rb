module Posts
  class AiDescriptionsController < ApplicationController
    before_action :authorize_author!

    def create
      title = params[:title].to_s.strip
      return render json: { error: "Title required" }, status: :unprocessable_entity if title.blank?

      # 🔑 IMPORTANT: pass TITLE, not PROMPT, to router
      result = Ai::Agent::Router.new(title).analyze

      render json: {
        description: expand_ruby_summary(result[:summary])
      }
    end

    private

    def expand_ruby_summary(summary)
      <<~TEXT
        #{summary}

        This post explores the topic in depth, highlighting key trends,
        practical insights, and what developers should expect going forward.

        By understanding this subject early, readers can make better
        technical decisions and stay ahead of upcoming changes.
      TEXT
    end

    private

    def prompt_from(title)
      "Write a clear blog post description for the title: #{title}"
    end
  end
end
