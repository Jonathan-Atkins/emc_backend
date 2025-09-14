require 'rails_helper'

RSpec.describe "Api::V1::Accounts", type: :request do
  describe "GET /index" do
    xit "returns http success" do
      get "/api/v1/accounts/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    xit "returns http success" do
      get "/api/v1/accounts/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/accounts/create"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /update" do
    xit "returns http success" do
      get "/api/v1/accounts/update"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /destroy" do
    xit "returns http success" do
      get "/api/v1/accounts/destroy"
      expect(response).to have_http_status(:success)
    end
  end
end
