class Admin::PortfoliosController < Admin::BaseController
  before_action :set_portfolio, only: [ :edit, :update, :destroy ]

  def index
    @portfolios = Portfolio.recent_first
  end

  def new
    @portfolio = Portfolio.new
  end

  def create
    @portfolio = Portfolio.new(portfolio_params)

    if @portfolio.save
      redirect_to admin_portfolios_path, notice: "Portfolio was created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @portfolio.update(portfolio_params)
      redirect_to admin_portfolios_path, notice: "Portfolio was updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @portfolio.destroy
    redirect_to admin_portfolios_path, notice: "Portfolio was deleted successfully."
  end

  private

  def set_portfolio
    @portfolio = Portfolio.find(params[:id])
  end

  def portfolio_params
    params.require(:portfolio).permit(:period, :title, :main_content, :tech_stack, :notes, :share_url, :shared_file)
  end
end
