require 'rails_helper'

RSpec.describe "Api::V1::ResumeUploads", type: :request do
  describe "GET /index" do
    xit "returns http success" do
      get "/api/v1/resume_uploads/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    xit "returns http success" do
      get "/api/v1/resume_uploads/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/resume_uploads/create"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /destroy" do
    xit "returns http success" do
      get "/api/v1/resume_uploads/destroy"
      expect(response).to have_http_status(:success)
    end
  end
end
