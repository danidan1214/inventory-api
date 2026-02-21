module Api
  module V1
    class SuppliersController < ApplicationController
      def index
        suppliers = Supplier.order(:name)
        render json: suppliers.map { |s| SupplierSerializer.new(s).as_json }
      end

      def create
        supplier = Supplier.new(supplier_params)
        if supplier.save
          render json: SupplierSerializer.new(supplier).as_json, status: :created
        else
          render json: { errors: supplier.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        supplier = Supplier.find(params[:id])
        if supplier.update(supplier_params)
          render json: SupplierSerializer.new(supplier).as_json
        else
          render json: { errors: supplier.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def supplier_params
        params.require(:supplier).permit(:name, :contact_email, :phone, :country)
      end
    end
  end
end
