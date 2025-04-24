class CategoriesController < ApplicationController
  # Display all categories
  def index
    @categories = Category.all
  end

  # Display products within a specific category
  def show
    @category = Category.find(params[:id])
    @products = @category.products
  end
end