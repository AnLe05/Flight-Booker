class FlightsController < ApplicationController
  def index
    @airports = Airport.all
    @dates = Flight.flight_dates
    @passenger_options = (1..4).to_a

    if params[:search]
      @flights = Flight.where(
        departure_airport_id: params[:departure_airport_id],
        arrival_airport_id: params[:arrival_airport_id]
      ).where('DATE(start_datetime) = ?', params[:date])
    else
      @flights = []
    end
  end
end