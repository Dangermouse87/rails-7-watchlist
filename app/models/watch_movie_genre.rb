class WatchMovieGenre < ApplicationRecord
  belongs_to :watch_movie
  belongs_to :watch_genre

  validates :watch_movie_id, uniqueness: { scope: :watch_genre_id }
end