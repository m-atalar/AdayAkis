class CandidatesController < ApplicationController
  before_action :set_candidate, only: %i[show update move score]

  def show
    @templates = ScorecardTemplate.order(:name)
  end

  def create
    job = Job.find(params[:job_id])
    candidate = job.candidates.new(params.expect(candidate: %i[name email scorecard_template_id]))
    if candidate.save
      redirect_to candidate
    else
      redirect_to job, alert: candidate.errors.full_messages.to_sentence
    end
  end

  # Aday bazinda degerlendirme formu secimi (puan girildiyse kilitlenir)
  def update
    if @candidate.scorecards.exists?
      redirect_to @candidate, alert: "Puan girildikten sonra form değiştirilemez"
    elsif @candidate.update(params.expect(candidate: [ :scorecard_template_id ]))
      redirect_to @candidate, notice: "Değerlendirme formu güncellendi"
    else
      redirect_to @candidate, alert: @candidate.errors.full_messages.to_sentence
    end
  end

  def move
    @candidate.move_to!(params[:stage])
    redirect_back_or_to @candidate, notice: "Aşama güncellendi"
  rescue Candidate::InvalidTransition => e
    redirect_to @candidate, alert: e.message
  end

  def score
    raw = params[:ratings].respond_to?(:to_unsafe_h) ? params[:ratings].to_unsafe_h : {}
    card = @candidate.scorecards.new(
      interviewer: params[:interviewer], note: params[:note],
      ratings: raw.transform_values(&:to_i)
    )
    if card.save
      redirect_to @candidate, notice: "Puan kaydedildi"
    else
      redirect_to @candidate, alert: card.errors.full_messages.to_sentence
    end
  end

  private

  def set_candidate
    @candidate = Candidate.find(params[:id])
  end
end
