module Ai
  class AnalyzePostJob < ApplicationJob
    queue_as :default

    def perform(post_id)
      post = Post.find_by(id: post_id)
      return unless post

      # analysis = Ai::ContentAnalyzer.new(post.body).call
      analysis = Ai::Agent::Router.new(post.body).analyze

      PostInsight.create!(
        post: post,
        word_count: analysis[:word_count],
        read_time: analysis[:read_time],
        length: analysis[:length],
        summary: analysis[:summary]
      )
    end
  end
end
