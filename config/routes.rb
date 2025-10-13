Rails.application.routes.draw do
  devise_for :users

  resources :short_urls, except: [:show]
  root to: "short_urls#index"

  get '/:code', to: 'redirects#show', as: :short
end
