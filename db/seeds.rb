# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
[ "OSA", "HND", "NRT", "KIX", "ITM", "CTS", "OKA", "FUK", "KOJ", "NGO", "JFK", "LGA", "SFO", "LHR", "LGW" ].each do |code|
  Airport.find_or_create_by!(code: code)
end
# Ensure that the airports are created with unique airport codes
Airport.find_or_create_by!(code: "HND") # Haneda Airport
Airport.find_or_create_by!(code: "NRT") # Narita International Airport
Airport.find_or_create_by!(code: "KIX") # Kansai International Airport
Airport.find_or_create_by!(code: "ITM") # Osaka International Airport
Airport.find_or_create_by!(code: "CTS") # New Chitose Airport
Airport.find_or_create_by!(code: "OKA") # Naha Airport
Airport.find_or_create_by!(code: "FUK") # Fukuoka Airport
Airport.find_or_create_by!(code: "KOJ") # Kagoshima Airport
Airport.find_or_create_by!(code: "NGO") # Chubu Centrair International Airport
Airport.find_or_create_by!(code: "JFK") # John F. Kennedy International Airport
Airport.find_or_create_by!(code: "LGA") # LaGuardia Airport
Airport.find_or_create_by!(code: "SFO") # San Francisco International Airport
Airport.find_or_create_by!(code: "LHR") # London Heathrow Airport
Airport.find_or_create_by!(code: "LGW") # London Gatwick Airport

Airport.all.each do |airport|
  # Ensure that each airport has at least one departure and one arrival flight
  Flight.find_or_create_by!(departure_airport: airport, arrival_airport: Airport.where.not(id: airport.id).sample, datetime: Time.now + rand(1..10).days, duration: rand(1..5), no_pax: rand(1..100))
  Flight.find_or_create_by!(arrival_airport: airport, departure_airport: Airport.where.not(id: airport.id).sample, datetime: Time.now + rand(1..10).days, duration: rand(1..5), no_pax: rand(1..100))
end
