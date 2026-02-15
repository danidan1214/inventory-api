module ErrorHandling
  extend ActiveSupport::Concern

  included do
    rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
    rescue_from ActiveRecord::RecordInvalid, with: :render_invalid
    rescue_from ActionController::ParameterMissing, with: :render_bad_request
  end

  private

  def render_not_found
    render json: { error: "Resource not found" }, status: :not_found
  end

  def render_invalid(error)
    render json: { errors: error.record.errors.full_messages }, status: :unprocessable_entity
  end

  def render_bad_request(error)
    render json: { error: error.message }, status: :bad_request
  end
end
