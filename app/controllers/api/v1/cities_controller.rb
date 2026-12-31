class Api::V1::CitiesController < Api::BaseController
  def index
    cities = City.order(:id)

    render json: cities.map { |city|
      {
        id: city.id,
        name_en: city.name_en,
        name_ar: city.name_ar
      }
    }
  end
end
