class CartController < ApplicationController
  def index
    @cart = session[:cart] || {}
    @products = Product.where(id: @cart.keys)
  end

  def add
    session[:cart] ||= {}
    product_id = params[:product_id]
    session[:cart][product_id] = (session[:cart][product_id] || 0) + 1
    redirect_to cart_index_path, notice: "Product added to cart."
  end
end