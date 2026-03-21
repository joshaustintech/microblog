module ApplicationHelper
  # Returns a short relative timestamp like Twitter: "2m", "4h", "21 Mar", "21 Mar 2024"
  def relative_time(time)
    diff = Time.current - time
    return "just now" if diff < 0
    if diff < 60
      "just now"
    elsif diff < 3_600
      "#{(diff / 60).floor}m"
    elsif diff < 86_400
      "#{(diff / 3_600).floor}h"
    elsif time.year == Time.current.year
      time.strftime("%-d %b")
    else
      time.strftime("%-d %b %Y")
    end
  end
end
