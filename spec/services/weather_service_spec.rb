require 'rails_helper'

RSpec.describe WeatherService do
  describe '#forecast' do
    before do
      Geocoder.configure(lookup: :test)
      Geocoder::Lookup::Test.add_stub("53711", [{ 'postal_code' => '53711', 'coordinates' => [43.028, -89.438] }])
      Geocoder::Lookup::Test.add_stub("85305", [{ 'postal_code' => '85305', 'coordinates' => [33.531, -112.2613] }])
    end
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