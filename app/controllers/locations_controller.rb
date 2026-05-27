class LocationsController < ApplicationController
  def states
    country = params[:country].to_s.upcase
    render json: LocationData.states_for(country)
  end

  def cities
    country    = params[:country].to_s.upcase
    state_code = params[:state].to_s.upcase
    render json: LocationData.cities_for(country, state_code)
  end
end
