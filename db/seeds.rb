# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Airport.destroy_all
Flight.destroy_all

# Seed Airports
airports = %w[SFO NYC LAX ORD ATL DFW DEN SEA BOS MIA].map do |code|
  Airport.create!(code: code)
end

# Seed Flights
100.times do
  from, to = airports.sample(2)
  Flight.create!(
    departure_airport: from,
    arrival_airport: to,
    start_datetime: Faker::Time.between(from: Date.today, to: 1.month.from_now),
    duration: rand(60..360)
  )
end