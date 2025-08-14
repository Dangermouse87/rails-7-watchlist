class CreateWatchMovieGenres < ActiveRecord::Migration[7.1]
  def change
    create_table :watch_movie_genres do |t|
      t.references :watch_movie, null: false, foreign_key: true
      t.references :watch_genre, null: false, foreign_key: true
      t.timestamps
    end
    
    add_index :watch_movie_genres, [:watch_movie_id, :watch_genre_id], unique: true
  end
end