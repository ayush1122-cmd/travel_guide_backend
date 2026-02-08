class Api::BaseController < ApplicationController
  before_action :authenticate_user!

  def authorize_admin!
    render json: { error: 'Admin access only' }, status: :forbidden unless current_user.admin?
  end
end
