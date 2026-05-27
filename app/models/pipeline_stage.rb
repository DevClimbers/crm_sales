class PipelineStage < ApplicationRecord
  has_many :prospects, dependent: :restrict_with_error

  validates :name, :position, presence: true
  validates :position, uniqueness: true

  default_scope { order(:position) }
end
