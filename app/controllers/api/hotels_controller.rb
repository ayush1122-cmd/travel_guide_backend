class Api::HotelsController < Api::BaseController
  before_action :authorize_admin!

  def create
    hotel = Hotel.new(hotel_params)

    if hotel.save
      render json: hotel_json(hotel), status: :created
    else
      render json: { errors: hotel.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def hotel_params
    params.require(:hotel).permit(
      :name,
      :price_per_night,
      :rating,
      :address,
      :map_link,
      :place_id,
      :image
    )
  end

  def hotel_json(hotel)
    hotel.as_json.merge(
      image_url: hotel.image.attached? ? url_for(hotel.image) : nil
    )
  end
end
