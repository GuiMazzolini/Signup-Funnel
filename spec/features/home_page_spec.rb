require "rails_helper"

RSpec.describe "Home page", type: :feature do
  it "displays the funnel welcome message" do
    visit root_path

    expect(page).to have_content("Welcome to your conversion funnel")
    expect(page).to have_link("Get started")
  end
end
