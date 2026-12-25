class JobsController < ApplicationController
  def index
    @jobs = Job.includes(:candidates).order(:title)
    @job = Job.new
  end

  def show
    @job = Job.find(params[:id])
    @candidates = @job.candidates.includes(:scorecard_template, :scorecards).order(:stage_changed_at)
    @templates = ScorecardTemplate.order(:name)
  end

  def create
    job = Job.new(params.expect(job: %i[title department]))
    if job.save
      redirect_to job
    else
      redirect_to root_path, alert: job.errors.full_messages.to_sentence
    end
  end
end
