class ContactMailer < ApplicationMailer
  default to: 'eshaam@eshaam.co.za'
  
  def contact_email(contact)
    @contact = contact
    mail(
      from: 'eshaam@eshaam.co.za',
      reply_to: @contact.email,
      subject: "Contact Form: #{@contact.subject}"
    )
  end
end