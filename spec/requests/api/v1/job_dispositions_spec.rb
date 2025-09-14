require 'rails_helper'

RSpec.describe "Api::V1::JobDispositions", type: :request do
  describe "GET /index" do
    xit "returns http success" do
      get "/api/v1/job_dispositions/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    xit "returns http success" do
      get "/api/v1/job_dispositions/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/job_dispositions/create"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /update" do
    xit "returns http success" do
      get "/api/v1/job_dispositions/update"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /destroy" do
    xit "returns http success" do
      get "/api/v1/job_dispositions/destroy"
      expect(response).to have_http_status(:success)
    end
  end
end
