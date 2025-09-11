require "sidekiq/web"
require "sidekiq/cron/web"

Rails.application.routes.draw do

  mount Sidekiq::Web => "/sidekiq"
  get "up" => "rails/health#show", as: :rails_health_check
  resources :exams, only: [:new, :create, :show]
end
