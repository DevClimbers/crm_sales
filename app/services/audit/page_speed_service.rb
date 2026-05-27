module Audit
  class PageSpeedService
    BASE_URL = "https://www.googleapis.com/pagespeedonline/v5/runPagespeed"

    def analyze(url:)
      query = {
        url:      url,
        strategy: "mobile",
        category: %w[performance seo accessibility]
      }
      query[:key] = ENV["GOOGLE_PAGESPEED_API_KEY"] if ENV["GOOGLE_PAGESPEED_API_KEY"].present?

      response = HTTParty.get(BASE_URL, query: query)
      return nil unless response.success?

      extract_metrics(response.parsed_response)
    rescue => e
      Rails.logger.error "PageSpeedService failed for #{url}: #{e.message}"
      nil
    end

    private

    def extract_metrics(data)
      categories = data.dig("lighthouseResult", "categories") || {}
      audits     = data.dig("lighthouseResult", "audits")     || {}

      {
        performance_score:    score(categories, "performance"),
        seo_score:            score(categories, "seo"),
        accessibility_score:  score(categories, "accessibility"),
        is_mobile_friendly:   audits.dig("viewport", "score").to_f >= 0.9,
        load_time_seconds:    (audits.dig("interactive", "numericValue").to_f / 1000).round(3),
        has_meta_title:       audits.dig("document-title", "score").to_f >= 0.9,
        has_meta_description: audits.dig("meta-description", "score").to_f >= 0.9,
        has_h1:               audits.dig("heading-order", "score").to_f >= 0.9,
        h1_count:             1,
        raw_pagespeed_data:   data
      }
    end

    def score(categories, key)
      val = categories.dig(key, "score")
      val ? (val * 100).round : nil
    end
  end
end
