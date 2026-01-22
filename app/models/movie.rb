class Movie < ApplicationRecord
  has_many :screenings

  scope :currently_playing, -> {
    where("release_date <= ? AND (end_date >= ? OR end_date IS NULL)", Date.today, Date.today)
  }
  scope :premieres, -> { where("release_date > ?", Date.today).order(release_date: :asc) }

  def youtube_id
    return nil if youtube_link.blank?
    if youtube_link.include?("v=")
      youtube_link.split("v=").last.split("&").first
    elsif youtube_link.include?("youtu.be/")
      youtube_link.split("youtu.be/").last
    end
  end
end