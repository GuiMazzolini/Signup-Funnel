require "rails_helper"

RSpec.describe "Signup", type: :request do
  describe "GET /signup/step1" do
    it "returns success" do
      get signup_step1_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /signup/step1" do
    it "stores email in session and redirects to step 2" do
      post signup_step1_path, params: { signup: { email: "user@example.com" } }

      expect(response).to redirect_to(signup_step2_path)
      expect(session[:signup]["email"]).to eq("user@example.com")
    end
  end

  describe "GET /signup/step2" do
    it "redirects without step 1 data" do
      get signup_step2_path
      expect(response).to redirect_to(signup_step1_path)
    end
  end
end
