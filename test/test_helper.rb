ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    def create_candidate(**attrs)
      template = ScorecardTemplate.create!(name: "Teknik", criteria: "Ruby\nTest")
      job = Job.create!(title: "Geliştirici", department: "Yazılım")
      job.candidates.create!({ name: "Aday", email: "aday@example.com", scorecard_template: template }.merge(attrs))
    end
  end
end
