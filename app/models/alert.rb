class Alert < ApplicationRecord
  belongs_to :product, optional: true
  belongs_to :warehouse, optional: true

  enum :severity, { info: "info", warning: "warning", critical: "critical" }

  validates :title, presence: true
  validates :severity, presence: true

  scope :unresolved, -> { where(resolved_at: nil) }
  scope :recent, -> { order(created_at: :desc) }

  def resolve!
    update!(resolved_at: Time.current)
  end
end
