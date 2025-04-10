# app/controllers/subscribers_controller.rb
class SubscribersController < ApplicationController
  def create
    email = params[:email]
    name = params[:name]

    begin
      # Initialize Mailchimp API client
      gibbon = Gibbon::Request.new(api_key: Rails.application.credentials.mailchimp_api_key)
      
      # Get the list ID from credentials or configure as needed
      list_id = Rails.application.credentials.mailchimp_list_id
      
      # Split name into first_name and last_name (Mailchimp prefers this format)
      name_parts = name.to_s.split
      first_name = name_parts[0] || ""
      last_name = name_parts[1..-1]&.join(" ") || ""
      
      # Create or update subscriber
      gibbon.lists(list_id).members(Digest::MD5.hexdigest(email.downcase)).upsert(
        body: {
          email_address: email,
          status: "subscribed",
          merge_fields: {
            FNAME: first_name,
            LNAME: last_name
          }
        }
      )
      
      redirect_to root_path, notice: "Thank you for subscribing!"
    rescue Gibbon::MailChimpError => e
      Rails.logger.error("Mailchimp error: #{e.message}")
      redirect_to root_path, alert: "Error subscribing. Please try again."
    rescue => e
      Rails.logger.error("Subscription error: #{e.message}")
      redirect_to root_path, alert: "Something went wrong. Please try again."
    end
  end
end