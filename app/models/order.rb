class Order < ApplicationRecord
  has_many :order_details
  belongs_to :customer, optional: true

  # Validations
  validates :total_price, presence: true, numericality: { greater_than_or_equal_to: 0 }
end