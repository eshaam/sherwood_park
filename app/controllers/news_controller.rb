class NewsController < ApplicationController
  def index
    @news = News.order(published_at: :desc)
  end
  
  def show
    @news = News.find_by!(slug: params[:id])
  end
end
