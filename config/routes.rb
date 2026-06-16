Rails.application.routes.draw do
  mount RailsHttpLab::Engine => RailsHttpLab.config.mount_path
  require "sidekiq/web"
  
  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check

  root "products#index"

  resources :products
  resource :cart, only: [ :show ]
  resources :cart_items, only: [ :create, :destroy ]
  resources :orders, only: [ :index, :show, :create ]
  resource :checkout, only: [ :show, :create ]

  resources :orders do
    member do
      patch :payment_callback
    end
  end

  Rails.application.routes.draw do
    mount Sidekiq::Web => "/sidekiq"
  end

  resources :orders do
    member do
      get :status
    end
  end
 end
