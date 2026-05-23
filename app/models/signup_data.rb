class SignupData
  include ActiveModel::Model
  include ActiveModel::Attributes
  include ActiveModel::Validations

  INTERESTS = %w[Math Science Languages History].freeze

  attribute :email, :string
  attribute :name, :string
  attribute :interest, :string

  # Step 1 — email
  validates :email,
            presence: true,
            format: {
              with: URI::MailTo::EMAIL_REGEXP,
              message: "must be a valid email address"
            },
            on: :step1

  # Step 2 — profile
  validates :name,
            presence: true,
            length: { minimum: 2, message: "must be at least %{count} characters" },
            on: :step2

  validates :interest,
            presence: true,
            inclusion: { in: INTERESTS, message: "must be one of: #{INTERESTS.join(', ')}" },
            on: :step2

  def self.from_session(data)
    data = data.to_h.stringify_keys
    new(
      email: data["email"],
      name: data["name"],
      interest: data["interest"] || data["subject"] # legacy session key
    )
  end

  def to_session
    {
      "email" => email,
      "name" => name,
      "interest" => interest
    }
  end

  def step1_complete?
    email.present? && valid?(:step1)
  end

  def step2_complete?
    step1_complete? && name.present? && interest.present? && valid?(:step2)
  end

  def complete?
    step2_complete? && valid?(:step1) && valid?(:step2)
  end
end
