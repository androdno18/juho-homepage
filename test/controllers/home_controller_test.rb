require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get root_url

    assert_response :success
    assert_select "h1", minimum: 1
    assert_select "h2", text: "Portfolio Search"
    assert_match portfolios(:one).title, response.body
  end

  test "should filter portfolios by search query" do
    get root_url, params: { q: "Study Tracker" }

    assert_response :success
    assert_select "article.portfolio-card dd", text: portfolios(:two).title, minimum: 1
    assert_select "article.portfolio-card dd", text: portfolios(:one).title, count: 0
  end
end
