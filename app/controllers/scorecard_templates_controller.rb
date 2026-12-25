class ScorecardTemplatesController < ApplicationController
  def index
    @templates = ScorecardTemplate.order(:name)
  end

  def create
    template = ScorecardTemplate.new(params.expect(scorecard_template: %i[name criteria]))
    if template.save
      redirect_to scorecard_templates_path, notice: "Form eklendi"
    else
      redirect_to scorecard_templates_path, alert: template.errors.full_messages.to_sentence
    end
  end
end
