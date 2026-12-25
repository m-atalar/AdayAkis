class Scorecard < ApplicationRecord
  SCALE = (1..5)

  belongs_to :candidate
  validates :interviewer, presence: true
  validate :ratings_match_template

  private

  def ratings_match_template
    return if candidate.nil?

    expected = candidate.scorecard_template.criteria_list
    valid = ratings.is_a?(Hash) && ratings.keys.sort == expected.sort &&
            ratings.values.all? { |v| SCALE.cover?(v) }
    errors.add(:ratings, "her kriter için 1-5 arası puan gerekli") unless valid
  end
end
