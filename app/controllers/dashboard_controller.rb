class DashboardController < ApplicationController
  def index
    @total_prospects = Prospect.count
    @without_website = Prospect.without_website.count
    @low_seo_count   = Prospect.with_low_seo.count
    @found_this_week = Prospect.found_this_week.count
    @last_scan         = ScanJob.order(:created_at).last
    @search_config     = SearchConfig.current
    @prospects_by_city = Prospect.where.not(city: [nil, ""]).group(:city).count.sort_by { |_, n| -n }
  end
end
