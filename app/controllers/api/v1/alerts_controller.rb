module Api
  module V1
    class AlertsController < ApplicationController
      def index
        alerts = Alert.unresolved.recent
        render json: paginate(alerts).map { |a| AlertSerializer.new(a).as_json }
      end

      def resolve
        alert = Alert.find(params[:id])
        alert.resolve!
        render json: AlertSerializer.new(alert).as_json
      end
    end
  end
end
