require "rails_helper"

RSpec.describe SignupData, type: :model do
  describe "step 1 validations" do
    it "requires a valid email" do
      signup = described_class.new(email: "")

      expect(signup.valid?(:step1)).to be false
      expect(signup.errors[:email]).to include("can't be blank")
    end

    it "rejects invalid email format" do
      signup = described_class.new(email: "not-an-email")

      expect(signup.valid?(:step1)).to be false
      expect(signup.errors[:email]).to include("must be a valid email address")
    end

    it "accepts a valid email" do
      signup = described_class.new(email: "user@example.com")

      expect(signup.valid?(:step1)).to be true
    end
  end

  describe "step 2 validations" do
    it "requires name with minimum length" do
      signup = described_class.new(name: "A", interest: "Math")

      expect(signup.valid?(:step2)).to be false
      expect(signup.errors[:name]).to include("must be at least 2 characters")
    end

    it "requires interest from allowed list" do
      signup = described_class.new(name: "Alex", interest: "Art")

      expect(signup.valid?(:step2)).to be false
      expect(signup.errors[:interest].first).to include("must be one of")
    end

    it "accepts valid name and interest" do
      signup = described_class.new(name: "Alex", interest: "Science")

      expect(signup.valid?(:step2)).to be true
    end
  end
end
