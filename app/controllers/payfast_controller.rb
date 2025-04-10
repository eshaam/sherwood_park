class PayfastController < ApplicationController
  # payfast_controller.rb
  def notify
    # Verify the notification is from PayFast
    if valid_payfast_request?(request)
      # Find or initialize donation
      donation = Donation.find_or_initialize_by(payment_id: params[:pf_payment_id])
      
      # Update status based on payment status
      if params[:payment_status] == "COMPLETE"
        donation.status = "completed"
        donation.save
      end
      
      render plain: "OK"
    else
      render plain: "Invalid request", status: :forbidden
    end
  end

  private

  def valid_payfast_request?(request)
    # Implement PayFast signature validation here
    # Check PayFast documentation for exact implementation
    true # Simplified for this example
  end
end