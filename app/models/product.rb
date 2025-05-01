class Product < ApplicationRecord
  has_one_attached :image
  has_many :product_categories
  has_many :categories, through: :product_categories

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :image, presence: true # Ensure an image is attached

  # Scopes for filtering
  scope :on_sale, -> { where("price < ?", 500) }
  scope :new_arrivals, -> { where("created_at >= ?", 1.month.ago) }
  scope :recently_updated, -> { where("updated_at >= ?", 1.week.ago) }

  # Define searchable attributes for Ransack
  def self.ransackable_attributes(auth_object = nil)
    %w[id name price description created_at updated_at]
  end

  # Define searchable associations for Ransack
  def self.ransackable_associations(auth_object = nil)
    %w[categories image_attachment image_blob product_categories]
  end
end