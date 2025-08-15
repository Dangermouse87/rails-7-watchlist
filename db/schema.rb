# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2025_08_14_110814) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "watch_genres", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_watch_genres_on_name", unique: true
  end

  create_table "watch_lists", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "watch_movie_genres", force: :cascade do |t|
    t.bigint "watch_movie_id", null: false
    t.bigint "watch_genre_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["watch_genre_id"], name: "index_watch_movie_genres_on_watch_genre_id"
    t.index ["watch_movie_id", "watch_genre_id"], name: "index_watch_movie_genres_on_watch_movie_id_and_watch_genre_id", unique: true
    t.index ["watch_movie_id"], name: "index_watch_movie_genres_on_watch_movie_id"
  end

  create_table "watch_movies", force: :cascade do |t|
    t.string "title"
    t.text "overview"
    t.string "poster_url"
    t.string "year"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "watch_users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_watch_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_watch_users_on_reset_password_token", unique: true
  end

  add_foreign_key "watch_movie_genres", "watch_genres"
  add_foreign_key "watch_movie_genres", "watch_movies"
end
