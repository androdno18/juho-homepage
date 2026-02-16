require "test_helper"
require "stringio"

class PortfolioTest < ActiveSupport::TestCase
  test "is valid with required attributes" do
    portfolio = Portfolio.new(
      period: "2025",
      title: "Example",
      main_content: "Built a service",
      tech_stack: "Rails",
      notes: "Done",
      share_url: "https://example.com"
    )

    assert portfolio.valid?
  end

  test "requires period, title, main content, and tech stack" do
    portfolio = Portfolio.new

    assert_not portfolio.valid?
    assert_includes portfolio.errors[:period], "can't be blank"
    assert_includes portfolio.errors[:title], "can't be blank"
    assert_includes portfolio.errors[:main_content], "can't be blank"
    assert_includes portfolio.errors[:tech_stack], "can't be blank"
  end

  test "requires share url to be http or https" do
    portfolio = portfolios(:one)
    portfolio.share_url = "ftp://example.com"

    assert_not portfolio.valid?
    assert_includes portfolio.errors[:share_url], "must start with http:// or https://"
  end

  test "search returns matching records" do
    result = Portfolio.search("Study Tracker")

    assert_equal [ portfolios(:two) ], result
  end

  test "can attach shared file" do
    portfolio = portfolios(:one)
    portfolio.shared_file.attach(
      io: StringIO.new("sample"),
      filename: "sample.txt",
      content_type: "text/plain"
    )

    assert portfolio.shared_file.attached?
  end
end
