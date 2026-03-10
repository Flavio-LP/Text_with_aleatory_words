Rails.application.routes.draw do
  root "game#index"
  get "words/random", to: "words#random", as: :random_word

  get "up" => "rails/health#show", as: :rails_health_check
end
