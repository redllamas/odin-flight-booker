class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id])
    @booking = Booking.new(flight: @flight)
    @passengers = Array.new(params[:num_tickets].to_i) { Passenger.new }
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      redirect_to @booking, notice: "Booking was successfully created."
    else
      @flight = @booking.flight
      @passengers = @booking.passengers.presence || Array.new(params[:num_tickets].to_i) { Passenger.new }
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.find(params[:id])
    @passengers = @booking.passengers
  end

  private

  # Strong parameters for booking, including nested passengers
  def booking_params
    params.require(:booking).permit(:flight_id, passengers_attributes: [ :name, :email ])
  end
end
