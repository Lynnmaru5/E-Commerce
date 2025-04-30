class Product < ApplicationRecord
  has_one_attached :image
  has_many :product_categories
  has_many :categories, through: :product_categories

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :description, presence: true, length: { minimum: 10 }

  # Scopes for filtering
  scope :on_sale, -> { where("price < ?", 500) }
  scope :new_arrivals, -> { where("created_at >= ?", 1.month.ago) }
  scope :recently_updated, -> { where("updated_at >= ?", 1.week.ago) }
end