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

  def update
    session[:cart][params[:product_id]] = params[:quantity].to_i
    redirect_to cart_index_path, notice: "Cart updated."
  end

  def remove
    session[:cart].delete(params[:product_id])
    redirect_to cart_index_path, notice: "Product removed from cart."
  end
end