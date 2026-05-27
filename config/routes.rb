Rails.application.routes.draw do
  root "home#index"
  get "dashboard", to: "dashboard#index"

  scope :signup, as: :signup, controller: :signup do
    get  "step1", action: :step1
    post "step1", action: :create_step1
    get  "step2", action: :step2
    post "step2", action: :create_step2
    get  "step3", action: :step3
    post "step3", action: :create_step3
    get  "complete", action: :complete
  end
end
