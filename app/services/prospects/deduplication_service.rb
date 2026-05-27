module Prospects
  class DeduplicationService
    def duplicate?(place_id:, business_name:, city:)
      return place_id_exists?(place_id) if place_id.present?
      fuzzy_match_exists?(business_name, city)
    end

    private

    def place_id_exists?(place_id)
      ::Prospect.exists?(google_maps_place_id: place_id)
    end

    def fuzzy_match_exists?(business_name, city)
      return false if business_name.blank? || city.blank?
      ::Prospect.where(city: city)
                .where("similarity(LOWER(business_name), LOWER(?)) >= 0.8", business_name)
                .exists?
    end
  end
end
