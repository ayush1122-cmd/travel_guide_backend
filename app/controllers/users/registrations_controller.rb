class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  def create
    build_resource(sign_up_params)

    resource.save
    if resource.persisted?
      render json: { message: 'User registered successfully' }, status: :created
    else
      render json: { errors: resource.errors.full_messages },
             status: :unprocessable_entity
    end
  end
end
