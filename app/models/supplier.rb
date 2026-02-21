class Supplier < ApplicationRecord
  has_many :products, dependent: :nullify

  validates :name, presence: true
  validates :contact_email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true

  scope :by_country, ->(country) { where(country: country) }
end
