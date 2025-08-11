require "application_system_test_case"

class FlightsTest < ApplicationSystemTestCase
  setup do
    @flight = flights(:one)
  end

  test "visiting the index" do
    visit flights_url
    assert_selector "h1", text: "Flights"
  end

  test "should create flight" do
    visit flights_url
    click_on "New flight"

    fill_in "Airport", with: @flight.Airport_id
    fill_in "Arrival airport", with: @flight.arrival_airport
    fill_in "Datetime", with: @flight.datetime
    fill_in "Departure airport", with: @flight.departure_airport
    fill_in "Duration", with: @flight.duration
    fill_in "No pax", with: @flight.no_pax
    click_on "Create Flight"

    assert_text "Flight was successfully created"
    click_on "Back"
  end

  test "should update Flight" do
    visit flight_url(@flight)
    click_on "Edit this flight", match: :first

    fill_in "Airport", with: @flight.Airport_id
    fill_in "Arrival airport", with: @flight.arrival_airport
    fill_in "Datetime", with: @flight.datetime.to_s
    fill_in "Departure airport", with: @flight.departure_airport
    fill_in "Duration", with: @flight.duration
    fill_in "No pax", with: @flight.no_pax
    click_on "Update Flight"

    assert_text "Flight was successfully updated"
    click_on "Back"
  end

  test "should destroy Flight" do
    visit flight_url(@flight)
    accept_confirm { click_on "Destroy this flight", match: :first }

    assert_text "Flight was successfully destroyed"
  end
end
