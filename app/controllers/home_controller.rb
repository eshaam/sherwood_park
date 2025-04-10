class HomeController < ApplicationController
  def index
    @featured_news = News.where(featured: true).order(published_at: :desc).limit(3)
  end
  def donate
    @donation = Donation.new
  end

  def about
  end

  def contact
    @contact = Contact.new
  end
end