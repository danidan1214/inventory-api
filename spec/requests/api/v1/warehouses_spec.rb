require "rails_helper"

RSpec.describe "Api::V1::Warehouses", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer #{JwtService.encode(user_id: user.id)}" } }

  it "lists warehouses" do
    get "/api/v1/warehouses", headers: headers
    expect(response).to have_http_status(:ok)
  end

  it "creates a warehouse" do
    post "/api/v1/warehouses", headers: headers,
                               params: { warehouse: { name: "South Hub", code: "WH-99", city: "Lima", country: "Peru" } }
    expect(response).to have_http_status(:created)
  end
end
