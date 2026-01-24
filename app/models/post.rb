class Post < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum :status, { draft: 0, published: 1 }

  validates :title, presence: true
  validates :body, presence: true
  validates :status, presence: true
end