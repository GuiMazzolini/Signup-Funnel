require "rails_helper"

RSpec.describe "CTA variant assignment", type: :request do
  describe "GET /" do
    it "assigns random CTA and visitor cookies on first visit" do
      get root_path

      expect(response).to have_http_status(:success)
      expect(cookies[:cta_variant]).to be_in(Signup::CTA_VARIANTS)
      expect(cookies[:visitor_token]).to be_present
    end

    it "keeps the same variant when cookie is already set" do
      cookies[:cta_variant] = "variant_a"
      get root_path

      expect(cookies[:cta_variant]).to eq("variant_a")
    end

    it "shows the control CTA label" do
      cookies[:cta_variant] = "control"
      get root_path

      expect(response.body).to include("Start Learning Free")
    end

    it "shows the C variant CTA label" do
      cookies[:cta_variant] = "variant_b"
      get root_path

      expect(response.body).to include("Try 7 Days Free")
    end
  end

  describe "signup completion" do
    it "persists the cookie variant on the Signup record" do
      cookies[:cta_variant] = "variant_a"

      post signup_step1_path, params: { signup: { email: "ab@example.com" } }
      post signup_step2_path, params: { signup: { name: "Alex", interest: "Math" } }
      post signup_step3_path

      expect(Signup.last.cta_variant).to eq("variant_a")
    end
  end
end
