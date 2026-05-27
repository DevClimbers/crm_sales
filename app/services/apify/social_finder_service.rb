module Apify
  class SocialFinderService
    ACTOR_ID = "apify~social-media-scraper"
    BASE_URL  = "https://api.apify.com/v2"

    def initialize
      @token = ENV.fetch("APIFY_API_TOKEN")
    end

    def find_socials(website_url:)
      run_id = start_run(website_url)
      poll_until_done(run_id)
      parse_results(fetch_results(run_id))
    rescue => e
      Rails.logger.error "SocialFinderService failed: #{e.message}"
      { facebook_url: nil, instagram_url: nil, linkedin_url: nil }
    end

    private

    def start_run(url)
      response = HTTParty.post(
        "#{BASE_URL}/acts/#{ACTOR_ID}/runs",
        headers: { "Authorization" => "Bearer #{@token}", "Content-Type" => "application/json" },
        body: { startUrls: [ { url: url } ] }.to_json
      )
      response.parsed_response.dig("data", "id")
    end

    def poll_until_done(run_id)
      60.times do
        status = HTTParty.get(
          "#{BASE_URL}/actor-runs/#{run_id}",
          headers: { "Authorization" => "Bearer #{@token}" }
        ).parsed_response.dig("data", "status")

        return if status == "SUCCEEDED"
        break if %w[FAILED ABORTED TIMED-OUT].include?(status)
        sleep 3
      end
    end

    def fetch_results(run_id)
      HTTParty.get(
        "#{BASE_URL}/actor-runs/#{run_id}/dataset/items",
        headers: { "Authorization" => "Bearer #{@token}" }
      ).parsed_response
    end

    def parse_results(results)
      item = Array(results).first || {}
      {
        facebook_url:  item["facebookUrl"],
        instagram_url: item["instagramUrl"],
        linkedin_url:  item["linkedinUrl"]
      }
    end
  end
end
