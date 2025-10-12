require "test_helper"

class CloudConfigsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cloud_config = cloud_configs(:one)
  end

  test "should get index" do
    get cloud_configs_url
    assert_response :success
  end

  test "should get new" do
    get new_cloud_config_url
    assert_response :success
  end

  test "should create cloud_config" do
    assert_difference("CloudConfig.count") do
      post cloud_configs_url, params: { cloud_config: { config: @cloud_config.config, name: @cloud_config.name } }
    end

    assert_redirected_to cloud_config_url(CloudConfig.last)
  end

  test "should show cloud_config" do
    get cloud_config_url(@cloud_config)
    assert_response :success
  end

  test "should get edit" do
    get edit_cloud_config_url(@cloud_config)
    assert_response :success
  end

  test "should update cloud_config" do
    patch cloud_config_url(@cloud_config), params: { cloud_config: { config: @cloud_config.config, name: @cloud_config.name } }
    assert_redirected_to cloud_config_url(@cloud_config)
  end

  test "should destroy cloud_config" do
    assert_difference("CloudConfig.count", -1) do
      delete cloud_config_url(@cloud_config)
    end

    assert_redirected_to cloud_configs_url
  end
end
