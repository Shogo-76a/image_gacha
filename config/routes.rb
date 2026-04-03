Rails.application.routes.draw do
  root "gacha#top"
  get "gacha/index", to:"gacha#index"
  
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
