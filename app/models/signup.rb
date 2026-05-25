class Signup < ApplicationRecord
  INTERESTS = SignupData::INTERESTS
  CTA_VARIANTS = %w[control variant_a variant_b].freeze

  validates :email,
            presence: true,
            format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }

  validates :name,
            presence: true,
            length: { minimum: 2, message: "must be at least %{count} characters" }

  validates :interest,
            presence: true,
            inclusion: { in: INTERESTS, message: "must be one of: #{INTERESTS.join(', ')}" }

  validates :cta_variant,
            presence: true,
            inclusion: { in: CTA_VARIANTS }
end
