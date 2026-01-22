class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :screening
  validates :status, inclusion: { in: %w(paid booked cancelled returned) }
end