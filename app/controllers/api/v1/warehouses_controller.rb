module Api
  module V1
    class WarehousesController < ApplicationController
      def index
        render json: Warehouse.order(:name).map { |w| WarehouseSerializer.new(w).as_json }
      end

      def create
        warehouse = Warehouse.new(warehouse_params)
        if warehouse.save
          render json: WarehouseSerializer.new(warehouse).as_json, status: :created
        else
          render json: { errors: warehouse.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def show
        warehouse = Warehouse.find(params[:id])
        render json: WarehouseSerializer.new(warehouse).as_json
      end

      private

      def warehouse_params
        params.require(:warehouse).permit(:name, :code, :city, :country)
      end
    end
  end
end
