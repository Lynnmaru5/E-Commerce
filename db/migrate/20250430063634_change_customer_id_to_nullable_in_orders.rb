class ChangeCustomerIdToNullableInOrders < ActiveRecord::Migration[7.2]
  def change
    change_column_null :orders, :customer_id, true
  end
end