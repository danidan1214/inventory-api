require "rails_helper"

RSpec.describe "Api::V1::Alerts", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer \#{JwtService.encode(user_id: user.id)}" } }
  let(:product) { create(:product) }
  let!(:alert) { Alert.create!(title: "Low stock", severity: "warning", product: product) }

  it "lists unresolved alerts" do
    get "/api/v1/alerts", headers: headers
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body).size).to eq(1)
  end

  it "resolves an alert" do
    post "/api/v1/alerts/\#{alert.id}/resolve", headers: headers
    expect(response).to have_http_status(:ok)
    expect(alert.reload.resolved_at).to be_present
  end
end
