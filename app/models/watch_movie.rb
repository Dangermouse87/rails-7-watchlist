class WatchMovie < ApplicationRecord
  has_many :watch_movie_genres, dependent: :destroy
  has_many :watch_genres, through: :watch_movie_genres
  # has_many :watch_movie_lists
  
  validates :title, presence: true, uniqueness: true
  validates :overview, presence: true
  validates :poster_url, presence: true
  validates :year, presence: true, numericality: { only_integer: true, greater_than: 1900}
  validates :watch_genres, presence: true, length: { minimum: 1 }
    
  def genre_names
    watch_genres.pluck(:name)
  end
end