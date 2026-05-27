class Visitor < ApplicationRecord
  validates :visitor_token, presence: true, uniqueness: true
  validates :cta_variant, presence: true, inclusion: { in: Signup::CTA_VARIANTS }
end
