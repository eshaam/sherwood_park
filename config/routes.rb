Rails.application.routes.draw do
  resources :contacts, only: [:new, :create]
  get "contact/create"
  resources :news, only: [:index, :show]
  namespace :admin do
    resources :tinymce_assets, only: [:create]
  end
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  get "pay_fast/payment"
  get "pay_fast/notify"
  get "donations/new"
  get "donations/create"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  
  namespace :admin do
    post 'froala/upload_image'
    post 'froala/upload_file'
  end
  # Defines the root path route ("/")
  resources :donations, only: [:new, :create]
  get "home/index", to: "home#index", as: :newsletter_subscriptions
  get "donate", to: "home#donate", as: :donate
  get "donations/success", to: "donations#success", as: :donation_success
  get "donations/fail", to: "donations#fail", as: :donation_fail

  post 'payfast/notify', to: 'payfast#notify', as: :payfast_notify
  resources :subscribers, only: [:create]
  get "about", to: "home#about", as: :about
  get "contact", to: "home#contact", as: :contact
  root "home#index"
end
