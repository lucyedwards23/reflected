# config/routes.rb
Rails.application.routes.draw do
  get "dashboard/show"
  get "pages/home"
  devise_for :users
  # This creates all the necessary routes for entries: new, create, show, edit, update, destroy
  resources :entry_records

  # This will be the teacher's private dashboard
  get 'dashboard', to: 'dashboard#show'

  # We'll set the public homepage later
  # root "pages#home"
  root "dashboard#show" 
end