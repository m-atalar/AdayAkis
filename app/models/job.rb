class Job < ApplicationRecord
  has_many :candidates, dependent: :destroy
  validates :title, :department, presence: true
end
