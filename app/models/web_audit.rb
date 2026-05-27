class WebAudit < ApplicationRecord
  belongs_to :prospect

  def critical?
    seo_score.present? && seo_score < 40
  end

  def overall_score
    scores = [ performance_score, seo_score, accessibility_score ].compact
    return nil if scores.empty?
    (scores.sum.to_f / scores.size).round
  end
end
