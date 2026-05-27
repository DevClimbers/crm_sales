module ApplicationHelper
  def score_badge_class(score)
    return "badge-ghost" if score.nil?
    score >= 90 ? "badge-success" : score >= 50 ? "badge-warning" : "badge-error"
  end

  def score_bar_class(score)
    return "bg-base-300" if score.nil?
    score >= 90 ? "bg-success" : score >= 50 ? "bg-warning" : "bg-error"
  end

  def activity_type_badge(type)
    colors = {
      "nota"    => "badge-ghost",
      "llamada" => "badge-info",
      "email"   => "badge-secondary",
      "reunion" => "badge-primary",
      "otro"    => "badge-ghost"
    }
    colors[type] || "badge-ghost"
  end
end
