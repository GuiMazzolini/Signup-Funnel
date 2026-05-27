require "rails_helper"

RSpec.describe Visitor, type: :model do
  it "is valid with token and CTA variant" do
    visitor = described_class.new(visitor_token: "abc123", cta_variant: "control")
    expect(visitor).to be_valid
  end

  it "requires a valid CTA variant" do
    visitor = described_class.new(visitor_token: "abc123", cta_variant: "invalid")
    expect(visitor).not_to be_valid
  end
end
