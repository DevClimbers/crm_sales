module Apify
  class GoogleMapsService
    ACTOR_ID = "compass~crawler-google-places"
    BASE_URL  = "https://api.apify.com/v2"

    def initialize(config)
      @config = config
      @token  = ENV.fetch("APIFY_API_TOKEN")
    end

    def search(category:)
      run_id = start_actor_run(category: category)
      poll_until_done(run_id)
      fetch_results(run_id)
    end

    private

    def start_actor_run(category:)
      response = HTTParty.post(
        "#{BASE_URL}/acts/#{ACTOR_ID}/runs",
        headers: { "Authorization" => "Bearer #{@token}", "Content-Type" => "application/json" },
        body: {
          searchString:      "#{category} en #{@config.city}",
          maxCrawledPlaces:  @config.max_prospects_per_scan,
          language:          "es"
        }.to_json
      )
      raise "Apify start error: #{response.body}" unless response.success?
      response.parsed_response.dig("data", "id")
    end

    def poll_until_done(run_id)
      120.times do
        status = HTTParty.get(
          "#{BASE_URL}/actor-runs/#{run_id}",
          headers: { "Authorization" => "Bearer #{@token}" }
        ).parsed_response.dig("data", "status")

        return if status == "SUCCEEDED"
        raise "Apify run failed with status: #{status}" if %w[FAILED ABORTED TIMED-OUT].include?(status)
        sleep 5
      end
      raise "Apify run timed out after 10 minutes"
    end

    def fetch_results(run_id)
      HTTParty.get(
        "#{BASE_URL}/actor-runs/#{run_id}/dataset/items",
        headers: { "Authorization" => "Bearer #{@token}" }
      ).parsed_response
    end
  end
end
