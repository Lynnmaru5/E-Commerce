class CartController < ApplicationController
  def index
    @cart = session[:cart] || {}
    @products = Product.where(id: @cart.keys)
  end

  def add
    session[:cart] ||= {}
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i

    # Ensure quantity is valid
    if quantity <= 0
      redirect_to products_path, alert: "Invalid quantity."
      return
    end

    # Add product to cart
    session[:cart][product_id] = (session[:cart][product_id] || 0) + quantity
    redirect_to cart_index_path, notice: "Product added to cart."
  end

  def update
    session[:cart][params[:product_id].to_s] = params[:quantity].to_i
    redirect_to cart_index_path, notice: "Cart updated."
  end

  def remove
    session[:cart].delete(params[:product_id].to_s)
    redirect_to cart_index_path, notice: "Product removed from cart."
  end
end