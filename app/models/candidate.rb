# Aday: durum akisi ve zaman kurallari burada tutulur.
class Candidate < ApplicationRecord
  class InvalidTransition < StandardError; end

  TRANSITIONS = {
    "applied"   => %w[screening rejected],
    "screening" => %w[interview rejected],
    "interview" => %w[offer rejected],
    "offer"     => %w[hired rejected],
    "hired"     => [],
    "rejected"  => [],
    "expired"   => []
  }.freeze

  LABELS = {
    "applied" => "Başvurdu", "screening" => "Ön eleme", "interview" => "Mülakat",
    "offer" => "Teklif", "hired" => "İşe alındı", "rejected" => "Reddedildi",
    "expired" => "Teklif süresi doldu"
  }.freeze

  # Bir adayin her asamada en fazla kac gun beklemesi gerektigi
  STAGE_SLA_DAYS = { "applied" => 3, "screening" => 5, "interview" => 7 }.freeze
  OFFER_VALID_DAYS = 7

  OFFER_WARNING_DAYS = 3

  belongs_to :job
  belongs_to :scorecard_template
  has_many :scorecards, dependent: :destroy

  before_validation { self.stage_changed_at ||= Time.current }

  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :stage, inclusion: { in: TRANSITIONS.keys }

  def self.expire_offers!
    where(stage: "offer").where(offer_expires_at: ..Time.current).find_each(&:expire!)
  end

  # "Bugun ne yapmaliyim": geciken adaylar, en uzun bekleyen once
  def self.overdue
    where(stage: STAGE_SLA_DAYS.keys).includes(:job).order(:stage_changed_at).select(&:overdue?)
  end

  def self.expiring_offers
    where(stage: "offer", offer_expires_at: Time.current..OFFER_WARNING_DAYS.days.from_now)
      .includes(:job).order(:offer_expires_at)
  end

  def days_waiting
    ((Time.current - stage_changed_at) / 1.day).floor
  end

  def next_stages
    offer_expired? ? [] : TRANSITIONS.fetch(stage)
  end

  def move_to!(target)
    expire!
    unless TRANSITIONS.fetch(stage).include?(target)
      raise InvalidTransition, "#{LABELS[stage]} durumundan #{LABELS[target] || target} durumuna geçilemez"
    end

    update!(stage: target, stage_changed_at: Time.current,
            offer_expires_at: target == "offer" ? OFFER_VALID_DAYS.days.from_now : nil)
  end

  def expire!
    update!(stage: "expired", stage_changed_at: Time.current) if offer_expired?
  end

  def offer_expired?
    stage == "offer" && offer_expires_at.present? && offer_expires_at <= Time.current
  end

  def overdue?
    days = STAGE_SLA_DAYS[stage]
    days.present? && stage_changed_at < days.days.ago
  end

  def average_score
    values = scorecards.flat_map { |card| card.ratings.values }
    values.empty? ? nil : (values.sum.to_f / values.size).round(1)
  end
end
