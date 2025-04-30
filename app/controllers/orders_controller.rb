class OrdersController < ApplicationController
  before_action :authenticate_user! # Ensure the user is logged in

  def new
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.customer_id = current_user.id # Assign the logged-in user's ID
    @order.total_price = calculate_total

    if @order.save
      session[:cart].each do |product_id, quantity|
        product = Product.find(product_id)
        @order.order_details.create(product: product, quantity: quantity, price: product.price)
      end
      session[:cart] = {} # Clear the cart
      redirect_to root_path, notice: "Order placed successfully! Your order ID is #{@order.id}."
    else
      flash.now[:alert] = "There was an issue with your order. Please try again."
      render :new
    end
  end

  private

  def order_params
    params.require(:order).permit(:status)
  end

  def calculate_total
    session[:cart].sum do |product_id, quantity|
      product = Product.find(product_id)
      product.price * quantity
    end
  end
end