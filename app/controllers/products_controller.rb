class ProductsController < ApplicationController
  def index
    @products = Product.all
    @products = @products.on_sale if params[:filter] == "on_sale"
    @products = @products.new_arrivals if params[:filter] == "new"
    @products = @products.recently_updated if params[:filter] == "recently_updated"
  end

  def show
    @product = Product.find(params[:id])
  end
end