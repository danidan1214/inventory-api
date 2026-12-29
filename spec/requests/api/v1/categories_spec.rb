require "rails_helper"

RSpec.describe "Api::V1::Categories", type: :request do
  let(:user) { create(:user) }
  let(:headers) { { "Authorization" => "Bearer #{JwtService.encode(user_id: user.id)}" } }

  describe "GET /api/v1/categories" do
    it "returns categories ordered by name" do
      create(:category, name: "Packaging")
      create(:category, name: "Electronics")

      get "/api/v1/categories", headers: headers

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).map { |c| c["name"] }).to eq(%w[Electronics Packaging])
    end

    it "returns unauthorized without a token" do
      get "/api/v1/categories"
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "POST /api/v1/categories" do
    it "creates a category with valid params" do
      expect do
        post "/api/v1/categories", params: { category: { name: "hand tools" } }, headers: headers
      end.to change(Category, :count).by(1)
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("Hand Tools")
    end

    it "returns validation errors with a blank name" do
      post "/api/v1/categories", params: { category: { name: "" } }, headers: headers
      expect(response).to have_http_status(:unprocessable_entity)
      expect(JSON.parse(response.body)["errors"]).to be_present
    end
  end

  describe "DELETE /api/v1/categories/:id" do
    it "deletes an empty category" do
      category = create(:category)
      expect { delete "/api/v1/categories/#{category.id}", headers: headers }.to change(Category, :count).by(-1)
      expect(response).to have_http_status(:no_content)
    end

    it "does not delete a category with products" do
      category = create(:category)
      create(:product, category: category)
      delete "/api/v1/categories/#{category.id}", headers: headers
      expect(response).to have_http_status(:unprocessable_entity)
      expect(Category.exists?(category.id)).to be(true)
    end
  end
end
