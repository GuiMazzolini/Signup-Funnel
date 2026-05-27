require "rails_helper"

RSpec.describe "Home", type: :request do
  describe "GET /" do
    it "returns success" do
      get root_path
      expect(response).to have_http_status(:success)
    end

    it "creates a visitor record from the cookie tracking" do
      expect { get root_path }.to change(Visitor, :count).by(1)
      expect(cookies[:visitor_token]).to be_present
    end
  end
end
