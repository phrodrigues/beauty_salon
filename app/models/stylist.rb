class Stylist < ApplicationRecord
  has_secure_password
  has_many :backoffice_sessions, dependent: :destroy

  has_many :appointments

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
