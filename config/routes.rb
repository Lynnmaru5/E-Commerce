Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users

  # Routes for static pages
  get "/contact", to: "pages#contact"
  get "/about", to: "pages#about"

  # Set the root path to display products
  root "products#index"

  # Routes for products
  resources :products, only: [:index, :show]

  # Routes for categories
  resources :categories, only: [:index, :show] # Added :show action for categories

  # Routes for the shopping cart
  resources :cart, only: [:index] do
    post :add, on: :collection
    patch :update, on: :collection # Added update action for cart
    delete :remove, on: :collection # Added remove action for cart
  end

  # Routes for orders (checkout process)
  resources :orders, only: [:new, :create]

  # Admin namespace for managing products, categories, and orders
  namespace :admin do
    resources :products
    resources :categories
    resources :orders
  end
end