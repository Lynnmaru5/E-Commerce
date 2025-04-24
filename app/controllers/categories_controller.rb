class OrdersController < ApplicationController
  def new
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.total_price = calculate_total
    if @order.save
      session[:cart].each do |product_id, quantity|
        product = Product.find(product_id)
        @order.order_items.create(product: product, quantity: quantity, price: product.price)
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
    session[:cart].sum do |product_id, quantity|
      product = Product.find(product_id)
      product.price * quantity
    end
  end
end.