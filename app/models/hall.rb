class Hall < ApplicationRecord
  has_many :screenings
  def layout
    JSON.parse(layout_data) rescue []
  end
end