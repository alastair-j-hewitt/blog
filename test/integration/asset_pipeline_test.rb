require 'test_helper'

class AssetPipelineTest < ActionDispatch::IntegrationTest
  test 'the layout can serve both application assets through Sprockets' do
    %w[application.js application.css].each do |name|
      get ActionController::Base.helpers.asset_path(name)
      assert_response :success
      assert_not_empty response.body
    end
  end
end
