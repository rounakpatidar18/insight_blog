Rails.application.routes.draw do
  devise_for :users

  authenticated :user do
    root to: "posts#index", as: :authenticated_root
  end

  unauthenticated do
    root to: "devise/sessions#new", as: :unauthenticated_root
  end

  resources :posts do
    collection do
      post :generate_description, to: "posts/ai_descriptions#create"
    end
  end
  
  resources :categories, except: :show
end