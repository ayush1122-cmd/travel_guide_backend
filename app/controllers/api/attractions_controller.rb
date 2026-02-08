class Api::AttractionsController < Api::BaseController
  before_action :authorize_admin!

  def create
    attraction = Attraction.new(attraction_params)

    if attraction.save
      render json: attraction_json(attraction), status: :created
    else
      render json: { errors: attraction.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  private

  def attraction_params
    params.require(:attraction).permit(
      :name,
      :distance,
      :how_to_reach,
      :map_link,
      :place_id,
      :image
    )
  end

  def attraction_json(attraction)
    attraction.as_json.merge(
      image_url: attraction.image.attached? ? url_for(attraction.image) : nil
    )
  end
end
