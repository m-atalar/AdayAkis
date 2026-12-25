require "test_helper"

class CandidateTest < ActiveSupport::TestCase
  test "asamalar sirayla ilerler" do
    candidate = create_candidate
    %w[screening interview offer hired].each { |stage| candidate.move_to!(stage) }
    assert_equal "hired", candidate.reload.stage
  end

  test "asama atlanamaz" do
    candidate = create_candidate
    assert_raises(Candidate::InvalidTransition) { candidate.move_to!("offer") }
    assert_equal "applied", candidate.reload.stage
  end

  test "reddedilen aday geri alinamaz" do
    candidate = create_candidate
    candidate.move_to!("rejected")
    assert_raises(Candidate::InvalidTransition) { candidate.move_to!("screening") }
  end

  test "asama suresi asilinca gecikmis sayilir" do
    candidate = create_candidate
    travel_to(2.days.from_now) { assert_not candidate.overdue? }
    travel_to(4.days.from_now) { assert candidate.overdue? }
  end

  test "teklif yedi gun icinde kabul edilebilir" do
    candidate = create_candidate(stage: "interview")
    candidate.move_to!("offer")
    travel_to(6.days.from_now) do
      candidate.move_to!("hired")
      assert_equal "hired", candidate.stage
    end
  end

  test "suresi dolan teklif kabul edilemez" do
    candidate = create_candidate(stage: "interview")
    candidate.move_to!("offer")
    travel_to(8.days.from_now) do
      assert_empty candidate.next_stages
      assert_raises(Candidate::InvalidTransition) { candidate.move_to!("hired") }
      assert_equal "expired", candidate.reload.stage
    end
  end

  test "puanlar adayin formundaki kriterlerle eslesmeli" do
    candidate = create_candidate
    assert_not candidate.scorecards.new(interviewer: "M", ratings: { "Ruby" => 5 }).valid?
    assert_not candidate.scorecards.new(interviewer: "M", ratings: { "Ruby" => 9, "Test" => 1 }).valid?
    candidate = Candidate.find(candidate.id)
    candidate.scorecards.create!(interviewer: "M", ratings: { "Ruby" => 5, "Test" => 4 })
    assert_equal 4.5, candidate.average_score
  end
end
