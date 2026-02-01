require 'rails_helper'

RSpec.describe "WeatherServices", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/weather_service/index"
      expect(response).to have_http_status(:success)
    end
  end

end
