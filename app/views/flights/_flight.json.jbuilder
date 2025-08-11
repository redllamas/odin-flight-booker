json.extract! flight, :id, :departure_airport, :arrival_airport, :datetime, :duration, :no_pax, :created_at, :updated_at
json.url flight_url(flight, format: :json)
