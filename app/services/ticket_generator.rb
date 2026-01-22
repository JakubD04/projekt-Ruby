require 'prawn'
require 'prawn/qrcode'
require 'rqrcode'

class TicketGenerator
  def self.generate_pdf(ticket_data)
    font_path = Rails.root.join('app/assets/fonts/Roboto-Regular.ttf')
    font_bold_path = Rails.root.join('app/assets/fonts/Roboto-Bold.ttf')

    pdf = Prawn::Document.new(page_size: 'A4', margin: 50)
    if File.exist?(font_path) && File.exist?(font_bold_path)
      pdf.font_families.update("Roboto" => {
        normal: font_path.to_s,
        bold: font_bold_path.to_s
      })
      pdf.font "Roboto"
    end

    pdf.font_size(26) { pdf.text "KINO CHELJOZ", style: :bold, align: :center }
    pdf.move_down 20
    pdf.stroke_horizontal_line 0, 500
    pdf.move_down 20

    # dane filmu
    pdf.font_size(20) { pdf.text ticket_data[:movie_title], style: :bold, align: :center }
    pdf.move_down 10
    pdf.font_size(14) do
      pdf.text "Data: #{ticket_data[:date]} | Godzina: #{ticket_data[:time]}", align: :center
      pdf.text "Sala: #{ticket_data[:hall_name]}", align: :center
    end

    pdf.move_down 30
    pdf.text "Twoje miejsca:", style: :bold, size: 14
    pdf.move_down 10

    ticket_data[:seats].each do |seat|
      pdf.text "#{seat[:label]} - #{seat[:price]} PLN", size: 12
    end

    pdf.move_down 20
    pdf.text "Łącznie do zapłaty: #{'%.2f' % ticket_data[:total_price]} PLN", style: :bold, size: 14

    pdf.move_down 50

    # kod qr
    seats_str = ticket_data[:seats].map { |s| s[:label] }.join(', ')
    qr_content = <<~TEXT
      NR REZERWACJI: #{ticket_data[:reservation_id]}
      FILM: #{ticket_data[:movie_title]}
      DATA: #{ticket_data[:date]} #{ticket_data[:time]}
      MIEJSCA: #{seats_str}
      KWOTA: #{'%.2f' % ticket_data[:total_price]} PLN
    TEXT

    pdf.text "Zeskanuj bilet przy wejściu:", align: :center, size: 10, color: "777777"
    pdf.move_down 10

    qrcode = RQRCode::QRCode.new(qr_content)
    pdf.render_qr_code(qrcode, dot: 3, align: :center)

    pdf.move_down 10
    pdf.text ticket_data[:reservation_id], align: :center, size: 12, style: :bold

    pdf.render
  end
end