require "rails_helper"

RSpec.describe "Api::V1::Reports", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer \#{JwtService.encode(user_id: user.id)}" } }

  it "returns inventory valuation" do
    get "/api/v1/reports/valuation", headers: headers
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to have_key("total")
  end

  it "returns low stock products" do
    get "/api/v1/reports/low_stock", headers: headers
    expect(response).to have_http_status(:ok)
  end
end
