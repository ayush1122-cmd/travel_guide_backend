class Api::PlacesController < Api::BaseController
  before_action :authenticate_user!

  def index
    places = Place.includes(
      image_attachment: :blob,
      hotels: [image_attachment: :blob],
      attractions: [image_attachment: :blob]
    )

    render json: places.map { |place| serialize_place(place) }
  end

  def show
    place = Place.includes(
      image_attachment: :blob,
      hotels: [image_attachment: :blob],
      attractions: [image_attachment: :blob]
    ).find(params[:id])

    render json: serialize_place(place)
  end

  def create
    place = Place.new(place_params)
    place.image.attach(params[:place][:image]) if params[:place][:image]
    place.save!

    render json: serialize_place(place), status: :created
  end

  private

  def place_params
    params.require(:place).permit(:name, :description, :map_link)
  end

  def serialize_place(place)
    {
      id: place.id,
      name: place.name,
      description: place.description,
      map_link: place.map_link,
      image_url: place.image.attached? ? url_for(place.image) : nil,

      hotels: place.hotels.map do |hotel|
        {
          id: hotel.id,
          name: hotel.name,
          price_per_night: hotel.price_per_night,
          rating: hotel.rating,
          address: hotel.address,
          map_link: hotel.map_link,
          image_url: hotel.image.attached? ? url_for(hotel.image) : nil
        }
      end,

      attractions: place.attractions.map do |attraction|
        {
          id: attraction.id,
          name: attraction.name,
          distance: attraction.distance,
          how_to_reach: attraction.how_to_reach,
          map_link: attraction.map_link,
          image_url: attraction.image.attached? ? url_for(attraction.image) : nil
        }
      end
    }
  end
end
