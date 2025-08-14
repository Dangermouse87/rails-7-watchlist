class WatchList < ApplicationRecord
  # has_many :watch_list_movies, dependent: :destroy
  # has_many :watch_movies, through: :watch_list_movies

  validates :name, uniqueness: true, presence: true
end
