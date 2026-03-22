Rails.application.routes.draw do
  root "gacha#index"
  get "gacha/random", to: "gacha#random", as: "random_gacha"

  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
