class WeatherServiceController < ApplicationController
  def index; end

  def show
    if params[:zip].present?
      weather_service = WeatherService.new(params[:zip])
      @forecast = weather_service.forecast
      @cached_data = weather_service.using_cached_data?
    end
  end
end
