class WeatherService
  def initialize(location_params)
    @location_params = location_params
  end

  def forecast
    coords = geocode_location_params
    fetch_weather_data(coords)
  end

  private

  def fetch_weather_data(coords)

  end

  def geocode_location_params
    results = Geocoder.search(@location_params, params: { type: 'postcode', filter: 'countrycode:us' })

    results.first.coordinates
  end
end