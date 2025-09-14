require 'rails_helper'

RSpec.describe "Api::V1::VerificationTokens", type: :request do
  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/verification_tokens/create"
      expect(response).to have_http_status(:success)
    end
  end
end
