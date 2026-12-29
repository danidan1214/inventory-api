require "rails_helper"

RSpec.describe "Api::V1::Suppliers", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer #{JwtService.encode(user_id: user.id)}" } }

  describe "GET /api/v1/suppliers" do
    it "returns suppliers ordered by name" do
      create(:supplier, name: "Nordic Parts AB")
      create(:supplier, name: "Andes Supply Co.")

      get "/api/v1/suppliers", headers: headers

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).map { |s| s["name"] }).to eq(["Andes Supply Co.", "Nordic Parts AB"])
    end

    it "returns unauthorized without a token" do
      get "/api/v1/suppliers"
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "POST /api/v1/suppliers" do
    it "creates a supplier with valid params" do
      params = { supplier: { name: "Pacific Traders", contact_email: "sales@pacific.example", country: "Peru" } }
      expect { post "/api/v1/suppliers", params: params, headers: headers }.to change(Supplier, :count).by(1)
      expect(response).to have_http_status(:created)
    end

    it "rejects an invalid contact email" do
      params = { supplier: { name: "Pacific Traders", contact_email: "not-an-email" } }
      post "/api/v1/suppliers", params: params, headers: headers
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "PATCH /api/v1/suppliers/:id" do
    it "updates supplier details" do
      supplier = create(:supplier)
      patch "/api/v1/suppliers/#{supplier.id}", params: { supplier: { country: "Ecuador" } }, headers: headers
      expect(response).to have_http_status(:ok)
      expect(supplier.reload.country).to eq("Ecuador")
    end

    it "returns not found for an unknown supplier" do
      patch "/api/v1/suppliers/0", params: { supplier: { country: "Ecuador" } }, headers: headers
      expect(response).to have_http_status(:not_found)
    end
  end
end
