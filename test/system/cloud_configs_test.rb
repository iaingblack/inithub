require "application_system_test_case"

class CloudConfigsTest < ApplicationSystemTestCase
  setup do
    @cloud_config = cloud_configs(:one)
  end

  test "visiting the index" do
    visit cloud_configs_url
    assert_selector "h1", text: "Cloud configs"
  end

  test "should create cloud config" do
    visit cloud_configs_url
    click_on "New cloud config"

    fill_in "Config", with: @cloud_config.config
    fill_in "Name", with: @cloud_config.name
    click_on "Create Cloud config"

    assert_text "Cloud config was successfully created"
    click_on "Back"
  end

  test "should update Cloud config" do
    visit cloud_config_url(@cloud_config)
    click_on "Edit this cloud config", match: :first

    fill_in "Config", with: @cloud_config.config
    fill_in "Name", with: @cloud_config.name
    click_on "Update Cloud config"

    assert_text "Cloud config was successfully updated"
    click_on "Back"
  end

  test "should destroy Cloud config" do
    visit cloud_config_url(@cloud_config)
    click_on "Destroy this cloud config", match: :first

    assert_text "Cloud config was successfully destroyed"
  end
end
