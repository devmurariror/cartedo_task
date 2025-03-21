class Api::V1::AuthenticationsController < ApplicationController
    def register
        user = User.new(user_params)
        if user.save
            render json: UserSerializer.new(user), status: :created
        else
            render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def login
        user = User.find_by(email: params[:email])
        if user&.authenticate(params[:password])
            token = JwtService.encode(user_id: user.id)
            render json: { token: token, user: UserSerializer.new(user) }, status: :ok
        else
            render json: { errors: "Invalid email or password" }, status: :unauthorized
        end
    end


    private

    def user_params
        params.permit(:name,:email, :password_digest, :role)
    end
end
