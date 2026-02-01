require 'rails_helper'

RSpec.describe WeatherService do
  describe '#forecast' do
    before do
      Geocoder.configure(lookup: :test)
      Geocoder::Lookup::Test.add_stub("53711", [
        { 'postal_code' => '53711',
          'coordinates' => [ 43.028, -89.438 ],
          'properties' => {
            'timezone' => {
              'name' => 'America/Chicago'
            }
          }
        }
      ])

      Geocoder::Lookup::Test.add_stub(
        "scoobydoo",
        Geocoder::Error.new("Invalid Request")
      )

      stub_request(:get, /api\.open-meteo\.com\/v1\/forecast/)
        .to_return(
          status: 200,
          body: File.read(Rails.root.join('spec/fixtures/open-meteo-response.json')),
          headers: { 'Content-Type' => 'application/json' }
        )
    end
    it 'returns the current temperature for zipcode' do
      service = WeatherService.new('53711')
      result = service.forecast

      expect(result).to include(:current_temp)
      expect(result[:current_temp]).to be_a(Numeric)
      expect(result[:current_temp]).to eq(25)
    end

    it 'returns high and low temps' do
      service = WeatherService.new('53711')
      result = service.forecast

      expect(result).to include(:high, :low)
      expect(result[:high]).to be_a(Numeric)
      expect(result[:low]).to be_a(Numeric)
      expect(result[:high]).to eq(25.9)
      expect(result[:low]).to eq(1.1)
    end

    it 'returns the 7 day forecast' do
      service = WeatherService.new('53711')
      result = service.forecast
      expect(result).to include(:extended)
      expect(result[:extended].size).to eq(7)
    end

    it 'handles bad zipcodes' do
      service = WeatherService.new('scoobydoo')
      expect { service.forecast }.to raise_error(Geocoder::Error)
    end
  end
end
