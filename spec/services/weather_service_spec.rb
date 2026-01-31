require 'rails_helper'

RSpec.describe WeatherService do
  describe '#forecast' do
    it 'returns the current temperature for zipcode' do
      service = WeatherService.new('53711')
      result = service.forecast

      expect(result).to include(:current_temp)
      expect(result[:current_temp]).to be_a(Numeric)
    end
    it 'returns high and low temps'
    it 'returns the 7 day forecast'
    it 'handles bad zipcodes'
  end
end