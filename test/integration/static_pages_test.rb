require "rails_helper"

RSpec.describe "StaticPages", type: :system do
  it "shows Sample App on the home page" do
    visit root_path
    expect(page).to have_content("Sample App")
  end
end
