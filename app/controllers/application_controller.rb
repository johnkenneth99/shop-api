class ApplicationController < ActionController::API
  before_action :authorize_check
  private

  def authorize_check
    auth_token = request.headers["Authorization"]&.split(" ")&.last

    decoded = JsonWebToken.decode(auth_token)

    @current_user = User.find(decoded[:user_id])
  rescue ActiveRecord::RecordNotFound, JWT::DecodeError
    render json: { errors: "Unauthorized" }, status: :Unauthorized
  end
end
