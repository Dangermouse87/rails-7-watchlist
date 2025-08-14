class CreateWatchMovies < ActiveRecord::Migration[7.1]
  def change
    create_table :watch_movies do |t|
      t.string :title
      t.text :overview
      t.string :poster_url
      t.string :year

      t.timestamps
    end
  end
end
