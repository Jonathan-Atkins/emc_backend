require 'rails_helper'

RSpec.describe "Api::V1::Blogs", type: :request do
  describe "GET /index" do
    xit "returns http success" do
      get "/api/v1/blogs/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    xit "returns http success" do
      get "/api/v1/blogs/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    xit "returns http success" do
      get "/api/v1/blogs/create"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /update" do
    xit "returns http success" do
      get "/api/v1/blogs/update"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /destroy" do
    xit "returns http success" do
      get "/api/v1/blogs/destroy"
      expect(response).to have_http_status(:success)
    end
  end
end
