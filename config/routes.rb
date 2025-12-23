Rails.application.routes.draw do

  devise_for :users
  resources :schools do
    resources :courses do
      resources :batches do
        member do
          patch :approve_enrollment
          patch :deny_enrollment
        end
        resources :enrollments, only: [:new, :create]
      end
    end
    resources :school_admins, only: [:new, :create]
  end
  # resources :courses
  resources :batches
  resources :enrollments

  root 'schools#index'

  namespace :api do
  namespace :v1 do
    resources :schools, only: [:index, :show] do
      resources :courses, only: [:index, :show] do
        resources :batches, only: [:index, :show]
      end
    end
    resources :batches, only: [:show] do
      resources :enrollments, only: [:index]
    end
  end
end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
