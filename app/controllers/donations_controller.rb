class DonationsController < ApplicationController
  def new
    @donation = Donation.new
  end

  def create
    @donation = Donation.new(donation_params)
    if @donation.save
        flash[:success] = "Thank you for your donation!"
    else
        flash[:success] = "Thank you for your donation!"
    end
  end

  def success
    # Find donation by token passed in URL
    @donation = Donation.find_by(session_id: session.id.to_s )
    
    if @donation
      # Mark as successful (you'll update with final status from notification)
    
      flash[:success] = "Thank you for your donation!"
    else
      flash[:error] = "We couldn't find your donation information."
      redirect_to root_path
    end
  end
  
  def fail
  end

  private



  def donation_params
    params.permit(:name, :email_address, :amount, :session_id)
  end
end
