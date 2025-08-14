class RemoveGenresFromWatchMovies < ActiveRecord::Migration[7.1]
  def change
    remove_column :watch_movies, :genre, :string, array: true, default: []
  end
end
