class ApplicationController < ActionController::API
  include ErrorHandling
  include Pagination

  before_action :authenticate_user!

  attr_reader :current_user

  private

  def authenticate_user!
    token = request.headers["Authorization"].to_s.split(" ").last
    payload = JwtService.decode(token)
    @current_user = User.find(payload[:user_id])
  rescue StandardError
    render json: { error: "Unauthorized" }, status: :unauthorized
  end
end
