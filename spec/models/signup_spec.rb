require "rails_helper"

RSpec.describe Signup, type: :model do
  describe "validations" do
    it "is valid with required attributes" do
      signup = described_class.new(
        email: "user@example.com",
        name: "Alex",
        interest: "Math",
        cta_variant: "control"
      )

      expect(signup).to be_valid
    end

    it "requires a valid email" do
      signup = described_class.new(email: "bad", name: "Alex", interest: "Math", cta_variant: "control")

      expect(signup).not_to be_valid
      expect(signup.errors[:email]).to be_present
    end
  end
end
