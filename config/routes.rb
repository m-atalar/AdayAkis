Rails.application.routes.draw do
  root "jobs#index"
  get "today" => "today#show", as: :today
  resources :jobs, only: %i[show create] do
    resources :candidates, only: :create
  end
  resources :candidates, only: %i[show update] do
    member do
      post :move
      post :score
    end
  end
  resources :scorecard_templates, only: %i[index create]
  get "up" => "rails/health#show", as: :rails_health_check
end
