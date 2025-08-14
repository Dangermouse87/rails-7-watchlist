class CreateWatchGenres < ActiveRecord::Migration[7.1]
  def change
    create_table :watch_genres do |t|
      t.string :name, null: false
      t.timestamps
    end
    
    add_index :watch_genres, :name, unique: true
  end
end