class ScorecardTemplate < ApplicationRecord
  has_many :candidates, dependent: :restrict_with_error
  validates :name, :criteria, presence: true

  def criteria_list
    criteria.to_s.lines.map(&:strip).reject(&:empty?).uniq
  end
end
