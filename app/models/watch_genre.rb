class WatchGenre < ApplicationRecord
  has_many :watch_movie_genres, dependent: :destroy

  validates :name, presence: true, uniqueness: true
end