require "test_helper"

class HiringFlowTest < ActionDispatch::IntegrationTest
  test "aday formu degistirilir, puanlanir ve ilerletilir" do
    candidate = create_candidate
    other = ScorecardTemplate.create!(name: "İletişim", criteria: "İletişim")

    get root_path
    assert_response :success
    get job_path(candidate.job)
    assert_response :success

    patch candidate_path(candidate), params: { candidate: { scorecard_template_id: other.id } }
    assert_equal other, candidate.reload.scorecard_template

    post score_candidate_path(candidate), params: { interviewer: "M", ratings: { "İletişim" => "4" } }
    assert_equal 4.0, candidate.reload.average_score

    post move_candidate_path(candidate), params: { stage: "screening" }
    follow_redirect!
    assert_select "strong", "Ön eleme"

    get scorecard_templates_path
    assert_response :success
  end
end
