require "rails_helper"

RSpec.describe "Landing page", type: :feature do
  it "displays the hero, benefits, and CTA" do
    visit root_path

    expect(page).to have_content("Start Learning Today")
    expect(page).to have_content("Flexible learning")
    expect(page).to have_content("Expert content")
    expect(page).to have_content("Track progress")
    expect(page).to have_link("Start Learning Free")
  end
end
