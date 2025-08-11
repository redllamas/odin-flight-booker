class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport", foreign_key: :departure_airport_id
  belongs_to :arrival_airport, class_name: "Airport", foreign_key: :arrival_airport_id
  belongs_to :booking, optional: true
  has_many :passengers, dependent: :destroy
  validates :departure_airport, presence: true
  validates :arrival_airport, presence: true
  validates :datetime, presence: true
  validates :duration, presence: true, numericality: { greater_than: 0 }
  validates :no_pax, presence: true, numericality: { greater_than_or_equal_to: 0 }



  scope :available_dates, -> {
    select("DATE(datetime) AS flight_date")
      .distinct
      .order("flight_date")
      .map { |r| r.flight_date } # returns an array of Date
    }
end
