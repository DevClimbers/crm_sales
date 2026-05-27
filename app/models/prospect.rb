class Prospect < ApplicationRecord
  belongs_to :pipeline_stage
  belongs_to :scan_job, optional: true
  has_one  :web_audit,   dependent: :destroy
  has_many :activities,  dependent: :destroy

  validates :business_name, presence: true

  scope :without_website, -> { where(website_url: [nil, ""]) }
  scope :with_website,    -> { where.not(website_url: [nil, ""]) }
  scope :with_low_seo,    -> { joins(:web_audit).where("web_audits.seo_score < 50") }
  scope :found_this_week, -> { where(found_at: 1.week.ago..) }
  scope :by_city,         ->(city) { where(city: city) }

  scope :filter_by, ->(filters) {
    result = all
    result = result.by_city(filters[:city])             if filters[:city].present?
    result = result.without_website                     if filters[:has_website] == "false"
    result = result.with_website                        if filters[:has_website] == "true"
    result = result.where(pipeline_stage_id: filters[:stage_id]) if filters[:stage_id].present?
    result = result.joins(:web_audit).where("web_audits.seo_score >= ?", filters[:min_seo]) if filters[:min_seo].present?
    result = result.joins(:web_audit).where("web_audits.seo_score <= ?", filters[:max_seo]) if filters[:max_seo].present?
    result
  }

  def has_website?
    website_url.present?
  end
end
