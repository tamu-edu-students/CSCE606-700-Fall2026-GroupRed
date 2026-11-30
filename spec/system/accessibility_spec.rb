# frozen_string_literal: true

require "rails_helper"
require "axe-capybara"
require "axe/dsl"

RSpec.describe "Page accessibility", type: :system do
  include Axe::DSL
  include Devise::Test::IntegrationHelpers

  before do
    driven_by :selenium, using: :headless_chrome, screen_size: [ 1_200, 900 ]
  end

  after do
    Warden.test_reset!
  end

  def expect_page_to_be_axe_clean(path)
    visit path
    Axe::DSL.send(:expect, page).to Axe::DSL.send(:be_axe_clean)
  end

  it "has no axe violations on the public pages" do
    aggregate_failures "public page accessibility" do
      [
        root_path,
        new_user_session_path,
        new_user_registration_path
      ].each do |path|
        expect_page_to_be_axe_clean(path)
      end
    end
  end

  context "when signed in with a profile" do
    let!(:user) { create(:user, role: "admin") }
    let!(:profile) { create(:profile, user: user) }
    let!(:other_profile) { create(:profile) }
    let!(:prospect_profile) do
      create(
        :profile,
        display_name: "Taylor",
        gender: "Woman",
        interested_in: "Men",
        age_min: 21,
        age_max: 30
      )
    end
    let!(:match) { create(:match, profile_1: profile, profile_2: other_profile) }
    let!(:message) { create(:message, match: match, sender: profile) }
    let!(:swipe) { create(:swipe, swiper: profile, prospect: other_profile, liked: true) }
    let!(:report) { create(:report, reporter: user, reportable: other_profile.user) }

    before do
      sign_in user
    end

    it "has no axe violations on the authenticated landing page" do
      expect_page_to_be_axe_clean(root_path)
    end

    it "has no axe violations on the companion pages" do
      aggregate_failures "companion page accessibility" do
        [
          companion_path,
          edit_companion_path
        ].each do |path|
          expect_page_to_be_axe_clean(path)
        end
      end
    end

    it "has no axe violations on the profile pages" do
      aggregate_failures "profile page accessibility" do
        [
          profile_path,
          edit_profile_path,
          confirm_destroy_profile_path
        ].each do |path|
          expect_page_to_be_axe_clean(path)
        end
      end
    end

    it "has no axe violations on people and block pages" do
      aggregate_failures "people and block page accessibility" do
        [
          person_path(other_profile.user),
          blocks_path,
          new_person_block_path(other_profile.user)
        ].each do |path|
          expect_page_to_be_axe_clean(path)
        end
      end
    end

    it "has no axe violations on conversation and match pages" do
      aggregate_failures "conversation and match page accessibility" do
        [
          conversations_path,
          matches_path,
          match_path(match),
          unmatch_match_path(match),
          confirm_destroy_match_message_path(match, message)
        ].each do |path|
          expect_page_to_be_axe_clean(path)
        end
      end
    end

    it "has no axe violations on report pages" do
      aggregate_failures "report and admin page accessibility" do
        [
          reports_path,
          new_person_report_path(other_profile.user),
          admin_path
        ].each do |path|
          expect_page_to_be_axe_clean(path)
        end
      end
    end

    it "has no axe violations on swipe pages, including a visible prospect" do
      visit swipes_path
      expect(page).to have_content(prospect_profile.display_name)
      Axe::DSL.send(:expect, page).to Axe::DSL.send(:be_axe_clean)

      aggregate_failures "swipe page accessibility" do
        [
          history_index_path,
          confirm_undo_swipes_path,
          confirm_change_decision_swipes_path(swipe_id: swipe.id)
        ].each do |path|
          expect_page_to_be_axe_clean(path)
        end
      end
    end
  end

  it "has no axe violations on the new-profile page" do
    user_without_profile = create(:user)
    sign_in user_without_profile

    expect_page_to_be_axe_clean(new_profile_path)
  end
end
