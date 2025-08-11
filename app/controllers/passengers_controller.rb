class PassengersController < ApplicationController
  def new
    @booking = Booking.find(params[:booking_id])
    @passenger = Passenger.new
  end
  def create
    @booking = Booking.find(params[:booking_id])
    @passenger = @booking.passengers.new(passenger_params)

    if @passenger.save
      redirect_to @booking, notice: "Passenger was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end
end
