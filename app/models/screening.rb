class Screening < ApplicationRecord
  belongs_to :movie
  belongs_to :hall
  has_many :bookings
  scope :active, -> { where(cancelled: false) }

  def formatted_time
    time.strftime("%H:%M")
  end
end