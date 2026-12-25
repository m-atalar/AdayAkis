class ApplicationController < ActionController::Base
  before_action { Candidate.expire_offers! }
end
