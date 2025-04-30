class RemoveForeignKeyFromOrders < ActiveRecord::Migration[7.2]
  def change
    remove_foreign_key :orders, column: :customer_id
  end
end