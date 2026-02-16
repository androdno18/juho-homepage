class Profile < ApplicationRecord
  has_one_attached :photo

  validates :name, :headline, :bio, presence: true
end
