class ContactsController < ApplicationController
  def new
    @contact = Contact.new
  end

  def create
    @contact = Contact.new(contact_params)
    
    if @contact.valid?
      begin
        ContactMailer.contact_email(@contact).deliver_now
        redirect_to root_path, notice: 'Message sent successfully!'
      rescue Net::SMTPAuthenticationError, Net::SMTPServerBusy, Net::SMTPSyntaxError, Net::SMTPFatalError, Net::SMTPUnknownError, EOFError => e
        Rails.logger.error("SMTP Error: #{e.message}")
        redirect_to contact_path, alert: 'Could not send message. Please try again later.'
      end
  
    else
      render :new, status: :unprocessable_entity
    end

    
  end

  private
  
  def contact_params
    params.require(:contact).permit(:name, :email, :phone, :subject, :message)
  end
end
