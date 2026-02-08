class Users::SessionsController < Devise::SessionsController
  respond_to :json

  def create
    self.resource = warden.authenticate!(auth_options)
    token = request.env['warden-jwt_auth.token']

    render json: {
      message: 'Logged in successfully',
      token: token
    }, status: :ok
  end
end
