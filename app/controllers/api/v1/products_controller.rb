module Api
  module V1
    class ProductsController < ApplicationController
      def index
        products = ProductSearch.new(
          scope: Product.includes(:category, :supplier),
          params: params
        ).call
        page = paginate(products)
        render json: page.map { |p| ProductSerializer.new(p).as_json }
      end

      def show
        product = Product.find(params[:id])
        render json: ProductSerializer.new(product).as_json
      end

      def create
        product = CreateProduct.new(product_params).call
        if product.persisted?
          ActivityLogger.log(action: "product.created", user: current_user, record: product)
          render json: ProductSerializer.new(product).as_json, status: :created
        else
          render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        product = Product.find(params[:id])
        if product.update(product_params)
          render json: ProductSerializer.new(product).as_json
        else
          render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        product = Product.find(params[:id])
        product.destroy
        head :no_content
      end

      private

      def product_params
        params.require(:product).permit(:sku, :name, :description, :unit_price,
                                        :low_stock_threshold, :category_id, :supplier_id)
      end
    end
  end
end
