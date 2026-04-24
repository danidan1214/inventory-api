require "rails_helper"

RSpec.describe "Api::V1::StockMovements", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer \#{JwtService.encode(user_id: user.id)}" } }
  let(:product) { create(:product) }
  let(:warehouse) { create(:warehouse) }

  before { create(:stock_item, product: product, warehouse: warehouse, quantity: 30) }

  describe "POST /api/v1/stock_movements" do
    it "records an inbound movement" do
      expect do
        post "/api/v1/stock_movements", headers: headers, params: {
          product_id: product.id,
          warehouse_id: warehouse.id,
          quantity: 10,
          movement_type: "inbound"
        }
      end.to change(StockMovement, :count).by(1)
      expect(response).to have_http_status(:created)
    end

    it "rejects outbound movements above available stock" do
      post "/api/v1/stock_movements", headers: headers, params: {
        product_id: product.id,
        warehouse_id: warehouse.id,
        quantity: 100,
        movement_type: "outbound"
      }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
