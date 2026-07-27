# frozen_string_literal: true

Rails.application.routes.draw do
  root "episodes#index"

  get "episodes", to: "episodes#index", as: :episodes

  resources :podcasts, only: [:show] do
    resources :episodes, only: [:show]
  end

  get "search", to: "search#show"
  get "about", to: "pages#about"
  get "health", to: "pages#health"
end
