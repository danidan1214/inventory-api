require "rails_helper"

RSpec.describe "Api::V1::Sessions", type: :request do
  let(:user) { create(:user, email: "ops@example.com", password: "password123") }

  describe "POST /api/v1/auth/login" do
    it "returns a token with valid credentials" do
      post "/api/v1/auth/login", params: { email: user.email, password: "password123" }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["token"]).to be_present
    end

    it "rejects invalid credentials" do
      post "/api/v1/auth/login", params: { email: user.email, password: "wrong" }
      expect(response).to have_http_status(:unauthorized)
    end
  end
end
