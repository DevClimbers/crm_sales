class ProspectSearchJob < ApplicationJob
  queue_as :search

  def perform(scan_job_id)
    scan_job   = ScanJob.find(scan_job_id)
    config     = scan_job.search_config
    dedup      = Prospects::DeduplicationService.new
    maps_svc   = Apify::GoogleMapsService.new(config)
    social_svc = Apify::SocialFinderService.new
    default_stage = PipelineStage.order(:position).first

    scan_job.update!(status: "running", started_at: Time.current)

    prospects_found = 0
    prospects_new   = 0

    search_terms = config.categories.presence || ["negocios locales"]

    search_terms.each do |category|
      results = maps_svc.search(category: category)

      results.each do |item|
        prospects_found += 1
        place_id      = item["placeId"]
        business_name = item["title"]

        next if dedup.duplicate?(place_id: place_id, business_name: business_name, city: config.city)

        website_url = item["website"]
        socials     = website_url.present? ? social_svc.find_socials(website_url: website_url) : {}

        begin
        prospect = ::Prospect.create!(
          pipeline_stage:       default_stage,
          scan_job:             scan_job,
          business_name:        business_name,
          category:             item["category"] || category,
          address:              item["address"],
          city:                 config.city,
          phone:                item["phone"],
          website_url:          website_url,
          google_maps_url:      item["url"],
          google_maps_place_id: place_id,
          rating:               item["totalScore"],
          review_count:         item["reviewsCount"],
          source:               "google_maps",
          found_at:             Time.current,
          **socials
        )

        WebAuditJob.perform_later(prospect.id) if prospect.has_website?
        prospects_new += 1
        rescue ActiveRecord::RecordNotUnique
          next
        end
      end
    end

    scan_job.update!(
      status:          "completed",
      prospects_found: prospects_found,
      prospects_new:   prospects_new,
      finished_at:     Time.current
    )

    Turbo::StreamsChannel.broadcast_update_to(
      "scan_jobs",
      target:  "dashboard_stats",
      partial: "dashboard/stats"
    )
  rescue => e
    scan_job&.update!(status: "failed", error_message: e.message, finished_at: Time.current)
    raise
  end
end
