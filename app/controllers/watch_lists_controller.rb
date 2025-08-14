class WatchListsController < ApplicationController
  before_action :set_list, only: [:show, :destroy]
  def index
    @lists = WatchList.all
    @list = WatchList.new
  end

  def show; end

  def new
    @list = WatchList.new
  end

  def create
    @list = WatchList.new(watch_list_params)
    if @list.save
      redirect_to watch_lists_path, notice: "Watch list created successfully"
    else
      redirect_to new_watch_list_path, status: :unprocessable_entity
    end
  end

  def destroy
    @list.destroy
    redirect_to watch_lists_path, status: :see_other
  end

  private

  def set_list
    @list = WatchList.find(params[:id])
  end

  def watch_list_params
    params.require(:watch_list).permit(:name)
  end
end
