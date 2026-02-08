Rails.application.routes.draw do
  devise_for :users,
  controllers: {
    registrations: 'users/registrations',
    sessions: 'users/sessions'
  }


  namespace :api do
    resources :places
    resources :hotels, only: [:create]
    resources :attractions, only: [:create]
    resources :places do
    resources :hotels, only: [:create]
    resources :attractions, only: [:create]
    end
  end
end
