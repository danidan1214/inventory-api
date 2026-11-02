require "rails_helper"

RSpec.describe "Api::V1::Users", type: :request do
  it "creates a user" do
    expect do
      post "/api/v1/users", params: { user: { name: "Ana", email: "ana@example.com", password: "secret123", role: "manager" } }
    end.to change(User, :count).by(1)
    expect(response).to have_http_status(:created)
  end

  it "rejects invalid user payloads" do
    post "/api/v1/users", params: { user: { name: "", email: "bad" } }
    expect(response).to have_http_status(:unprocessable_entity)
  end
end
