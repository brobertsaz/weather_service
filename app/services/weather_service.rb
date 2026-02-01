class WeatherService
  BASE_URL="https://api.open-meteo.com/v1/forecast"

  def initialize(location_params)
    @location_params = location_params
  end

  def forecast
    @params = geocode_location_params
    data = fetch_weather_data
    return nil unless data

    formatted_data = normalize_forecast_data(data)
    formatted_data
  end

  private

  def normalize_forecast_data(data)
    {
      current_temp: data.dig('current', 'temperature_2m'),
      temp_unit: data.dig('current_units', 'temperature_2m'),
      high: data.dig('daily', 'temperature_2m_max', 0),
      low: data.dig('daily', 'temperature_2m_min', 0),
      location: data['timezone'],
      extended: build_extended_forecast(data),
      zipcode: @location_params
    }
  end

  def build_extended_forecast(data)
    data.dig('daily', 'time').each_with_index.map do |date, i|
      {
        date: date,
        high: data.dig('daily', 'temperature_2m_max', i),
        low: data.dig('daily', 'temperature_2m_min', i)
      }
    end
  end

  def fetch_weather_data
    url = build_url
    response = HTTParty.get(url)
    response
  end

  def build_url
    BASE_URL + "?latitude=#{@params[0]}&longitude=#{@params[1]}&hourly&current=temperature_2m&daily=temperature_2m_max,temperature_2m_min&temperature_unit=fahrenheit&timezone=#{@params[2]}"
  end

  def geocode_location_params
    begin
      results = Geocoder.search(@location_params, params: { type: 'postcode', filter: 'countrycode:us' })
    rescue
      raise Geocoder::Error.new('invalid request')
    end

    location_params = results.first.coordinates << results.first.data['properties']['timezone']['name']
    location_params
  end
end