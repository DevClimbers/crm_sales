class SearchConfig < ApplicationRecord
  include LocationData

  has_many :scan_jobs

  validates :city, :country, :radius_km, presence: true
  validates :country, inclusion: { in: LocationData::COUNTRIES.keys }
  validates :max_prospects_per_scan, numericality: { greater_than: 0, less_than_or_equal_to: 500 }
  validates :auto_scan_interval_hours, numericality: { greater_than_or_equal_to: 12 }

  def self.current
    first_or_create!(
      city:                       "Ciudad de México",
      country:                    "MX",
      state:                      "CMX",
      radius_km:                  25,
      categories:                 [],
      auto_scan_enabled:          false,
      auto_scan_interval_hours:   24,
      max_prospects_per_scan:     100
    )
  end

  def state_name
    LocationData.state_name(country, state)
  end
end
