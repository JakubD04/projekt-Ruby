module ApplicationHelper
  # Odpowiednik formatDateInput
  def format_date_input(date)
    return '' unless date
    date.to_date.iso8601
  end

  # Odpowiednik truncateDescription
  def truncate_description(text, length = 40)
    return 'Brak opisu' if text.blank?
    truncate(text, length: length)
  end

  # Helper do statusów biletów (zastępuje logikę z Admin.hbs)
  def status_badge(status)
    case status
    when 'paid'
      content_tag(:span, 'Opłacony', class: 'text-green-600 font-bold')
    when 'finished'
      content_tag(:span, 'Zakończony', class: 'text-gray-500 font-bold')
    when 'cancelled'
      content_tag(:span, 'Anulowany', class: 'text-red-600 font-bold')
    else
      status
    end
  end
end