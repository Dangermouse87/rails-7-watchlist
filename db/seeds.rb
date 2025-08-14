# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "json"
require "open-uri"

WatchMovie.destroy_all
WatchGenre.destroy_all
WatchMovieGenre.destroy_all

api_key = ENV["TMDB_API_KEY"]
movie_url = "https://api.themoviedb.org/3/movie/top_rated?api_key=#{api_key}"
genre_url = "https://api.themoviedb.org/3/genre/movie/list?api_key=#{api_key}"

movie_response = URI.parse(movie_url).read
movie_results = JSON.parse(movie_response)

genre_response = URI.parse(genre_url).read
genre_results = JSON.parse(genre_response)

movies = movie_results["results"]

genre_results["genres"].each do |genre_data|
  WatchGenre.find_or_create_by!(name: genre_data["name"])
end

movies.each do |movie|
  # Get genre names for each movie
  movie_genre_names = movie["genre_ids"].map do |id| 
    genres_array = genre_results["genres"] 
    matching_genre = genres_array.find do |genre|
      genre["id"] == id
    end
    matching_genre["name"]
  end
  
  # Find the genre instances
  movie_genres = WatchGenre.where(name: movie_genre_names)

  new_movie = WatchMovie.new(
    title: movie["title"],
    overview: movie["overview"],
    poster_url: "https://image.tmdb.org/t/p/w500#{movie["poster_path"]}",
    year: movie["release_date"].split("-")[0].to_i
  )
  
  # Attach the genres to the movie
  new_movie.watch_genres = movie_genres

  if new_movie.save
    puts "Created #{movie["title"]} with genres: #{movie_genre_names.join(", ")}"
  else
    puts "Failed to create #{movie["title"]}: #{new_movie.errors.full_messages}"
  end
end

