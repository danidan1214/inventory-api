module Api
  module V1
    class StockMovementsController < ApplicationController
      def index
        movements = StockMovement.includes(:product, :warehouse, :user).recent
        render json: paginate(movements).map { |m| StockMovementSerializer.new(m).as_json }
      end

      def create
        movement = AdjustStock.new(
          product: Product.find(params[:product_id]),
          warehouse: Warehouse.find(params[:warehouse_id]),
          user: current_user,
          movement: {
            quantity: params[:quantity],
            movement_type: params[:movement_type],
            reference: params[:reference],
            notes: params[:notes]
          }
        ).call
        render json: StockMovementSerializer.new(movement).as_json, status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
      end
    end
  end
end
