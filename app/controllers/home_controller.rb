class HomeController < ApplicationController
  def index
    @profile = Profile.first
    @query = params[:q].to_s.strip

    portfolios = Portfolio.recent_first
    @featured_portfolios = portfolios.limit(3)
    @portfolios = @query.present? ? portfolios.search(@query) : portfolios
  end
end
