# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Account settings", type: :system do
  # Called inside each example, as rspec-rails only picks the JS driver after
  # this group's own before hooks have run.
  def visit_account_settings
    sign_in_as create(:user)
    resize_window(1280, 800)
    visit account_settings_path
  end

  it "has its own sidenav" do
    visit_account_settings

    expect(page).to have_css("h1", text: "Account settings")
    expect(page).to have_css("aside nav a[aria-current='page']", text: "Account settings")
    expect(page).to have_no_css("aside nav a", text: /\AAccount\z/)
  end

  it "goes back to the account page" do
    visit_account_settings
    click_on "Back to Account"

    expect(page).to have_current_path(account_path)
  end
end
