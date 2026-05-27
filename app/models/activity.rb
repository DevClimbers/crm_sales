class Activity < ApplicationRecord
  belongs_to :prospect

  TYPES = %w[nota llamada email reunion otro].freeze

  validates :activity_type, inclusion: { in: TYPES }
  validates :description,   presence: true

  default_scope { order(created_at: :desc) }
end
