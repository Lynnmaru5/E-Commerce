class AddTotalPriceToOrders < ActiveRecord::Migration[7.2]
  def change
    add_column :orders, :total_price, :decimal, precision: 10, scale: 2
  end
end