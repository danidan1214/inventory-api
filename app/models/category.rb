class Category < ApplicationRecord
  has_many :products, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :description, length: { maximum: 500 }

  scope :alphabetical, -> { order(:name) }

  before_validation :normalize_name

  private

  def normalize_name
    self.name = name.to_s.strip.titleize
  end
end
