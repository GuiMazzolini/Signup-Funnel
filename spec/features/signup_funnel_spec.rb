require "rails_helper"

RSpec.describe "Signup funnel", type: :feature do
  it "completes all three steps" do
    visit signup_step1_path(variant: "control")

    expect(page).to have_css("[data-signup-progress]")
    expect(page).to have_content("Step 1 of 3")

    fill_in "Email address", with: "learner@example.com"
    click_button "Continue"

    expect(page).to have_current_path(signup_step2_path)
    expect(page).to have_content("Step 2 of 3")
    fill_in "Full name", with: "Alex Student"
    select "Science", from: "Subject interest"
    click_button "Continue"

    expect(page).to have_current_path(signup_step3_path)
    expect(page).to have_content("Step 3 of 3")
    expect(page).to have_content("learner@example.com")
    expect(page).to have_content("Alex Student")
    expect(page).to have_content("Science")

    click_button "Confirm signup"

    expect(page).to have_current_path(signup_complete_path)
    expect(page).to have_content("You're all set!")

    record = Signup.find_by(email: "learner@example.com")
    expect(record).to have_attributes(
      name: "Alex Student",
      interest: "Science",
      cta_variant: "control"
    )
    expect(record.created_at).to be_present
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
