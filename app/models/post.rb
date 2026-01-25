class Post < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_one :post_insight, dependent: :destroy

  enum :status, { draft: 0, published: 1 }

  validates :title, :body, :status, presence: true
end
