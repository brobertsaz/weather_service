require 'rails_helper'

RSpec.describe "WeatherServices", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get weather_service_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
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
    it "returns http success" do
      get weather_service_show_path(zip: '53711')
      expect(response).to have_http_status(:success)
    end
  end
end
