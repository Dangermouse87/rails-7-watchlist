require 'rails_helper'

RSpec.describe WatchList, type: :model do
  describe 'validations' do
    it 'is valid with a name' do
      watch_list = WatchList.new(name: 'My Watch List')
      expect(watch_list).to be_valid
    end

    it 'is invalid without a name' do
      watch_list = WatchList.new(name: nil)
      expect(watch_list).not_to be_valid
      expect(watch_list.errors[:name]).to include("can't be blank")
    end

    it 'is invalid with a duplicate name' do
      WatchList.create!(name: 'My Watch List')
      duplicate_list = WatchList.new(name: 'My Watch List')
      expect(duplicate_list).not_to be_valid
      expect(duplicate_list.errors[:name]).to include('has already been taken')
    end
  end

  describe 'associations' do
    it 'has many watch_list_movies' do
      expect(WatchList.reflect_on_association(:watch_list_movies).macro).to eq :has_many
    end

    it 'has many watch_movies through watch_list_movies' do
      expect(WatchList.reflect_on_association(:watch_movies).macro).to eq :has_many
    end
  end
end
