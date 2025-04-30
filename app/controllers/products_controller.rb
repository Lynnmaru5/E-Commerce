class ProductsController < ApplicationController
  add_breadcrumb "Home", :root_path
  add_breadcrumb "Products", :products_path, only: [:index, :show]

  def index
    @products = Product.all

    # Apply filtering
    @products = @products.on_sale if params[:filter] == "on_sale"
    @products = @products.new_arrivals if params[:filter] == "new"
    @products = @products.recently_updated if params[:filter] == "recently_updated"

    # Apply search by keyword
    @products = @products.where("products.name LIKE ?", "%#{params[:keyword]}%") if params[:keyword].present?

    # Apply search by category
    @products = @products.joins(:categories).where(categories: { id: params[:category_id] }) if params[:category_id].present?

    # Apply pagination
    @products = @products.page(params[:page]).per(10)
  end

  def show
    @product = Product.find(params[:id])
    add_breadcrumb @product.name, product_path(@product)
  end
end