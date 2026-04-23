Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  resources :users, only: [:index, :show, :edit, :update]
  resources :posts, only: [:index, :new, :create, :destroy]
  resources :likes, only: [:create, :destroy]
  resources :comments, only: [:create, :destroy]
  resources :follows, only: [:create, :update, :destroy]
end