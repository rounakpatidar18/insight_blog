class PostInsight < ApplicationRecord
  belongs_to :post

  validates :word_count, :read_time, :length, presence: true
end
