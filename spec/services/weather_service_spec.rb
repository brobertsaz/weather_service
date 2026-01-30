require 'rails_helper'

RSpec.describe WeatherService do
  describe '#forecast' do
    it 'returns the current temperature for zipcode'
    it 'returns high and low temps'
    it 'returns the 7 day forecast'
    it 'handles bad zipcodes'
  end
end