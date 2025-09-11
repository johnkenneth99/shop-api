class AuthController < ApplicationController
  skip_before_action :authorize_check, only: [ :login, :signup ]

  def signup
    @user = User.create(user_params)

    if @user.save
      token = JsonWebToken.encode({ user_id: @user.id })

      render json: { token: token }, status: :created
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  def login
    @user = User.find_by(email: params[:email])

    if @user&.authenticate(params[:password])
      token = JsonWebToken.encode({ user_id: @user.id })

      render json: { token: token }, status: :ok
    else
      render json: { errors: "Invalid Credentials" }, status: :unauthorized
    end
  end

  private

  def user_params
      params.expect(user: [ :email, :password ])
  end
end
