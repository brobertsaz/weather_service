class WeatherServiceController < ApplicationController
  def index; end

  def show
    @forecast = WeatherService.new(params[:zip]).forecast
  end
end
