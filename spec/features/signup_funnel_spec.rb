require "rails_helper"

RSpec.describe "Signup funnel", type: :feature do
  # 1) Successful complete signup flow (all 3 steps)
  # 5) CTA variant is persisted through signup
  # 6) Signup data is saved to database
  it "completes the full funnel and persists signup data" do
    visit signup_step1_path(variant: "control")

    # `have_css` matcher: verifies a DOM element exists.
    expect(page).to have_css("[data-signup-progress]")
    # `have_content` matcher: verifies visible text on the page.
    expect(page).to have_content("Step 1 of 3")

    fill_in "Email address", with: "learner@example.com"
    click_button "Continue"

    # `eq` matcher: strict equality check.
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

    # Database change assertion: verifies a new row was persisted.
    expect do
      click_button "Confirm signup"
    end.to change(Signup, :count).by(1)

    expect(page).to have_current_path(signup_complete_path)
    expect(page).to have_content("You're all set!")

    record = Signup.find_by(email: "learner@example.com")
    # `eq` on a scalar column.
    expect(record.cta_variant).to eq("control")
    # Attribute matcher for multiple columns.
    expect(record).to have_attributes(
      name: "Alex Student",
      interest: "Science"
    )
    expect(record.created_at).to be_present
  end

  # 2) Invalid email shows error message
  it "shows validation errors for an invalid email" do
    visit signup_step1_path
    fill_in "Email address", with: "not-an-email"
    click_button "Continue"

    expect(page).to have_current_path(signup_step1_path)
    expect(page).to have_content("must be a valid email")
  end

  # 3) Cannot skip to step 2 without completing step 1
  it "redirects step 2 when step 1 is incomplete" do
    visit signup_step2_path

    expect(page).to have_current_path(signup_step1_path)
    expect(page).to have_content("Please enter your email")
  end

  # Optional extra guard for completeness: step 3 cannot be accessed
  # without completing step 2.
  it "redirects step 3 when step 2 is incomplete" do
    visit signup_step1_path
    fill_in "Email address", with: "learner@example.com"
    click_button "Continue"

    visit signup_step3_path

    expect(page).to have_current_path(signup_step2_path)
    expect(page).to have_content("Please complete your profile")
  end

  # 4) "Back" button works correctly
  # We also infer session continuity by verifying previously entered values
  # are still present when navigating back and forth.
  it "navigates correctly with back buttons and keeps entered data" do
    visit signup_step1_path
    fill_in "Email address", with: "backtest@example.com"
    click_button "Continue"

    fill_in "Full name", with: "Back Tester"
    select "History", from: "Subject interest"

    # Step 2 -> Back -> Step 1
    click_link "Back"
    expect(page).to have_current_path(signup_step1_path)
    expect(page).to have_field("Email address", with: "backtest@example.com")

    # Step 1 -> Continue -> Step 2 again
    click_button "Continue"
    expect(page).to have_current_path(signup_step2_path)
    fill_in "Full name", with: "Back Tester"
    select "History", from: "Subject interest"

    # Step 2 -> Continue -> Step 3
    click_button "Continue"
    expect(page).to have_current_path(signup_step3_path)

    # Step 3 -> Back -> Step 2
    click_link "Back"
    expect(page).to have_current_path(signup_step2_path)
    expect(page).to have_field("Full name", with: "Back Tester")
    expect(page).to have_select("Subject interest", selected: "History")
  end
end
