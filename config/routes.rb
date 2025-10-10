Rails.application.routes.draw do
  devise_for :users
  resources :entry_records
  get 'dashboard', to: 'dashboard#show'

  # Set the homepage to the 'home' action in the 'PagesController'
  root "pages#home"
end