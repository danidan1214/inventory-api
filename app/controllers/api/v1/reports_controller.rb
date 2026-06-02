module Api
  module V1
    class ReportsController < ApplicationController
      def valuation
        warehouse = Warehouse.find_by(id: params[:warehouse_id]) if params[:warehouse_id]
        render json: InventoryValuation.new(warehouse: warehouse).call
      end

      def low_stock
        products = Product.low_stock
        render json: products.map { |p| LowStockProductSerializer.new(p).as_json }
      end
    end
  end
end
