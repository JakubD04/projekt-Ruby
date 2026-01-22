class TicketMailer < ApplicationMailer
  default from: "Kino Cheljoz <#{ENV['EMAIL_USER']}>"

  def ticket_email(user, ticket_data)
    @user = user
    @ticket = ticket_data

    # generuje pdf
    pdf_content = TicketGenerator.generate_pdf(ticket_data)

    attachments["Bilet_#{ticket_data[:reservation_id]}.pdf"] = {
      mime_type: 'application/pdf',
      content: pdf_content
    }
    mail(
      to: @user.email,
      subject: "Twój bilet: #{ticket_data[:movie_title]}"
    )
  end
  # reset hasl
  def reset_password_email(user)
    @user = user
    @reset_url = reset_password_url(token: @user.reset_token)

    mail(to: @user.email, subject: "Reset hasła w Kinie Cheljoz")
  end
end