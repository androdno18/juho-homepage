require "test_helper"

class Admin::PortfoliosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @portfolio = portfolios(:one)
  end

  test "should get index" do
    get admin_portfolios_url, headers: admin_headers
    assert_response :success
  end

  test "should get new" do
    get new_admin_portfolio_url, headers: admin_headers
    assert_response :success
  end

  test "should require authentication" do
    get admin_portfolios_url

    assert_response :unauthorized
  end

  test "should create portfolio" do
    assert_difference("Portfolio.count", 1) do
      post admin_portfolios_url,
           params: {
             portfolio: {
               period: "2026.01 - 2026.02",
               title: "New Project",
               main_content: "Implemented admin CRUD",
               tech_stack: "Rails 8, Hotwire",
               notes: "Automated tests added",
               share_url: "https://example.com/new-project"
             }
           },
           headers: admin_headers
    end

    assert_redirected_to admin_portfolios_url
  end

  test "should get edit" do
    get edit_admin_portfolio_url(@portfolio), headers: admin_headers

    assert_response :success
  end

  test "should update portfolio" do
    patch admin_portfolio_url(@portfolio),
          params: {
            portfolio: {
              title: "Updated Portfolio Title"
            }
          },
          headers: admin_headers

    assert_redirected_to admin_portfolios_url
    assert_equal "Updated Portfolio Title", @portfolio.reload.title
  end

  test "should destroy portfolio" do
    assert_difference("Portfolio.count", -1) do
      delete admin_portfolio_url(@portfolio), headers: admin_headers
    end

    assert_redirected_to admin_portfolios_url
  end

  private

  def admin_headers
    {
      "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials(
        "admin",
        "password"
      )
    }
  end
end
