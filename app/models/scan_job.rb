class ScanJob < ApplicationRecord
  belongs_to :search_config
  has_many :prospects

  STATUSES = %w[pending running completed failed].freeze
  TRIGGERS = %w[manual scheduled].freeze

  validates :status,  inclusion: { in: STATUSES }
  validates :trigger, inclusion: { in: TRIGGERS }

  scope :recent,   -> { order(created_at: :desc) }
  scope :running,  -> { where(status: "running") }
  scope :today,    -> { where(created_at: Time.current.all_day) }

  def duration_seconds
    return nil unless started_at && finished_at
    (finished_at - started_at).to_i
  end
end
