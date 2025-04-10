Rails.application.routes.draw do
  get "pages/contact"
  get "pages/about"
  get "products/index"
  get "products/show"
  # Set the root path to display products
  root "products#index"

  # Routes for products
  resources :products, only: [:index, :show]

  # Routes for categories
  resources :categories, only: [:index]

  # Routes for the shopping cart
  resources :cart, only: [:index]

  # Routes for orders (checkout process)
  resources :orders, only: [:new, :create]

  # Admin namespace for managing products, categories, and orders
  namespace :admin do
    resources :products
    resources :categories
    resources :orders
  end
end