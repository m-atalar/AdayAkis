# Ise alim yoneticisinin tek ekrani. JSON ciktisi agent'lar icindir (salt okunur).
class TodayController < ApplicationController
  def show
    @overdue = Candidate.overdue
    @expiring = Candidate.expiring_offers

    respond_to do |format|
      format.html
      format.json do
        render json: { overdue: @overdue.map { |c| item(c) }, expiring_offers: @expiring.map { |c| item(c) } }
      end
    end
  end

  private

  def item(candidate)
    {
      id: candidate.id, name: candidate.name, job: candidate.job.title, stage: candidate.stage,
      days_waiting: candidate.days_waiting, offer_expires_at: candidate.offer_expires_at,
      next_stages: candidate.next_stages, url: candidate_url(candidate)
    }
  end
end
