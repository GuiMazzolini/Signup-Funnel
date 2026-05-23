require "rails_helper"

RSpec.describe "Signup funnel", type: :feature do
  it "completes all three steps" do
    visit signup_step1_path

    fill_in "Email address", with: "learner@example.com"
    click_button "Continue"

    expect(page).to have_current_path(signup_step2_path)
    fill_in "Full name", with: "Alex Student"
    select "Science", from: "Subject interest"
    click_button "Continue"

    expect(page).to have_current_path(signup_step3_path)
    expect(page).to have_content("learner@example.com")
    expect(page).to have_content("Alex Student")
    expect(page).to have_content("Science")

    click_button "Confirm signup"

    expect(page).to have_current_path(signup_complete_path)
    expect(page).to have_content("You're all set!")
  end

  it "redirects step 2 when step 1 is incomplete" do
    visit signup_step2_path

    expect(page).to have_current_path(signup_step1_path)
    expect(page).to have_content("Please enter your email")
  end

  it "redirects step 3 when step 2 is incomplete" do
    visit signup_step1_path
    fill_in "Email address", with: "learner@example.com"
    click_button "Continue"

    visit signup_step3_path

    expect(page).to have_current_path(signup_step2_path)
    expect(page).to have_content("Please complete your profile")
  end

  it "shows validation errors on step 1" do
    visit signup_step1_path
    fill_in "Email address", with: "not-an-email"
    click_button "Continue"

    expect(page).to have_current_path(signup_step1_path)
    expect(page).to have_content("must be a valid email")
  end
end
