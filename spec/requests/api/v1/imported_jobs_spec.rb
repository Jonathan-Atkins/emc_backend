require 'rails_helper'

RSpec.describe "Api::V1::ImportedJobs", type: :request do
  describe "GET /index" do
    xit "returns http success" do
      get "/api/v1/imported_jobs/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    xit "returns http success" do
      get "/api/v1/imported_jobs/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/imported_jobs/create"
      expect(response).to have_http_status(:success)
    end
  end
end
