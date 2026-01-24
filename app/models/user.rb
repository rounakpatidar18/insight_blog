class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  enum :role, { reader: 0, author: 1 }

  after_initialize do
    self.role ||= "reader"
  end
end
