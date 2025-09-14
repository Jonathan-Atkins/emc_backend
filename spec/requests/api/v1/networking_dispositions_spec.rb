require 'rails_helper'

RSpec.describe "Api::V1::NetworkingDispositions", type: :request do
  describe "GET /index" do
    xit "returns http success" do
      get "/api/v1/networking_dispositions/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    xit "returns http success" do
      get "/api/v1/networking_dispositions/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/networking_dispositions/create"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /update" do
    xit "returns http success" do
      get "/api/v1/networking_dispositions/update"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /destroy" do
    xit "returns http success" do
      get "/api/v1/networking_dispositions/destroy"
      expect(response).to have_http_status(:success)
    end
  end
end
