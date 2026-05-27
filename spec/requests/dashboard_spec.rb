require "rails_helper"

RSpec.describe "Dashboard", type: :request do
  let(:auth_header) do
    ActionController::HttpAuthentication::Basic.encode_credentials("admin", "password")
  end

  before do
    Visitor.create!(visitor_token: "v1", cta_variant: "control")
    Visitor.create!(visitor_token: "v2", cta_variant: "variant_a")
    Visitor.create!(visitor_token: "v3", cta_variant: "variant_b")
    Signup.create!(email: "a@example.com", name: "Alex", interest: "Math", cta_variant: "control")
    Signup.create!(email: "b@example.com", name: "Bea", interest: "Science", cta_variant: "variant_a")
  end

  it "requires basic authentication" do
    get dashboard_path
    expect(response).to have_http_status(:unauthorized)
  end

  it "renders analytics data when authenticated" do
    get dashboard_path, headers: { "HTTP_AUTHORIZATION" => auth_header }

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Total visitors")
    expect(response.body).to include("3")
    expect(response.body).to include("Total signups")
    expect(response.body).to include("2")
    expect(response.body).to include("Conversion by CTA variant")
    expect(response.body).to include("Start Learning Free")
    expect(response.body).to include("Get Started Now")
    expect(response.body).to include("Try 7 Days Free")
  end
end
