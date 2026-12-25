require "test_helper"

class TodayTest < ActionDispatch::IntegrationTest
  test "geciken aday ve suresi yaklasan teklif listelenir, digerleri listelenmez" do
    late = create_candidate(name: "Geciken", stage: "screening", stage_changed_at: 6.days.ago)
    offer = create_candidate(name: "Teklifli", stage: "offer", offer_expires_at: 2.days.from_now)
    create_candidate(name: "Yeni")

    get today_path(format: :json)
    body = response.parsed_body
    assert_equal [ late.id ], body["overdue"].map { |c| c["id"] }
    assert_equal [ offer.id ], body["expiring_offers"].map { |c| c["id"] }
    assert_equal %w[interview rejected], body["overdue"].first["next_stages"]

    get today_path
    assert_response :success
    assert_select "a", "Geciken"
    assert_select "a", { text: "Yeni", count: 0 }
  end
end
