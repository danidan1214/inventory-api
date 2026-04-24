require "rails_helper"

RSpec.describe "Api::V1::Products", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer \#{JwtService.encode(user_id: user.id)}" } }
  let!(:product) { create(:product) }

  describe "GET /api/v1/products" do
    it "returns a successful response" do
      get "/api/v1/products", headers: headers
      expect(response).to have_http_status(:ok)
    end

    it "filters by search term" do
      get "/api/v1/products", params: { q: product.sku }, headers: headers
      expect(JSON.parse(response.body).map { |p| p["sku"] }).to include(product.sku)
    end
  end

  describe "POST /api/v1/products" do
    let(:params) do
      { product: { sku: "NEW-1000", name: "Safety Helmet", unit_price: 25.5, low_stock_threshold: 5 } }
    end

    it "creates a product" do
      expect { post "/api/v1/products", params: params, headers: headers }.to change(Product, :count).by(1)
      expect(response).to have_http_status(:created)
    end

    it "returns validation errors for invalid data" do
      params[:product][:unit_price] = -5
      post "/api/v1/products", params: params, headers: headers
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "DELETE /api/v1/products/:id" do
    it "deletes the product" do
      delete "/api/v1/products/\#{product.id}", headers: headers
      expect(response).to have_http_status(:no_content)
    end
  end
end
