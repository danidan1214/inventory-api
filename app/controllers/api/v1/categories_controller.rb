module Api
  module V1
    class CategoriesController < ApplicationController
      def index
        render json: Category.alphabetical.map { |c| CategorySerializer.new(c).as_json }
      end

      def create
        category = Category.new(category_params)
        if category.save
          render json: CategorySerializer.new(category).as_json, status: :created
        else
          render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        category = Category.find(params[:id])
        if category.destroy
          head :no_content
        else
          render json: { error: category.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def category_params
        params.require(:category).permit(:name, :description)
      end
    end
  end
end
