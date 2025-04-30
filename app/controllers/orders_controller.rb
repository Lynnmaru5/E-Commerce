class OrdersController < ApplicationController
  before_action :authenticate_user! # Ensure the user is logged in

  def new
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.customer_id = current_user.id # Assign the logged-in user's ID
    Rails.logger.debug "Current User: #{current_user.inspect}" # Debug statement
    Rails.logger.debug "Customer ID: #{@order.customer_id}" # Debug statement
    @order.total_price = calculate_total
    Rails.logger.debug "Calculated Total Price: #{@order.total_price}" # Debug statement
    if @order.save
      session[:cart].each do |product_id, quantity|
        product = Product.find(product_id)
        @order.order_details.create(product: product, quantity: quantity, price: product.price)
      end
      session[:cart] = {}
      redirect_to root_path, notice: "Order placed successfully."
    else
      render :new
    end
  end

  private

  def order_params
    params.require(:order).permit(:status)
  end

  def calculate_total
    total = session[:cart].sum do |product_id, quantity|
      product = Product.find(product_id)
      product.price * quantity
    end
    Rails.logger.debug "Total Calculation: #{total}" # Debug statement
    total
  end
end