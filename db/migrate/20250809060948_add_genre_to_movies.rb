class AddGenreToMovies < ActiveRecord::Migration[7.1]
  def change
    add_column :watch_movies, :genre, :string, array: true, default: []
  end
end
