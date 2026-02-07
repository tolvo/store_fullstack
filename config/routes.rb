Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  # Set root route
  # A root route defines the default page of your application.
  root "products#index"

  # get "/products", to: "products#index"

  # get "/products/new", to: "products#new"
  # post "/products", to: "products#create"

  # get "/products/:id", to: "products#show"

  # get "/products/:id/edit", to: "products#edit"
  # patch "/products/:id", to: "products#update"
  # put "/products/:id", to: "products#update"

  # delete "/products/:id", to: "products#destroy"

  # All the above routes can be replaced with the following single line:
  resources :products do
    resources :subscribers, only: [ :create ]
  end
  get "unsubscribe/:token", to: "unsubscribes#show", as: :unsubscriber
end
