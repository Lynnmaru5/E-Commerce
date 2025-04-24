class Product < ApplicationRecord
  has_one_attached :image
  has_many :product_categories
  has_many :categories, through: :product_categories

  # Scopes for filtering
  scope :on_sale, -> { where("price < ?", 500) }
  scope :new_arrivals, -> { where("created_at >= ?", 1.month.ago) }
  scope :recently_updated, -> { where("updated_at >= ?", 1.week.ago) }
end