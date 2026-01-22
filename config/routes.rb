Rails.application.routes.draw do
  get "pages/price_list"
  get "pages/contact"
  root 'movies#index'

  # reset hasla
  post 'password/forgot', to: 'password_resets#create', as: 'forgot_password'
  get 'password/reset/:token', to: 'password_resets#edit', as: 'reset_password'
  patch 'password/reset/:token', to: 'password_resets#update'

  get 'repertuar', to: 'movies#repertory', as: 'repertuar'
  get 'api/repertuar', to: 'movies#repertory_api'
  get 'zapowiedzi', to: 'movies#premieres', as: 'zapowiedzi'

  get 'cennik', to: 'pages#price_list', as: 'cennik'
  get 'kontakt', to: 'pages#contact', as: 'kontakt'

  post 'reset-password-confirm', to: 'password_resets#update'

  get 'logowanie', to: 'sessions#new', as: 'logowanie'
  post 'logowanie', to: 'sessions#create'
  delete 'wyloguj', to: 'sessions#destroy', as: 'wyloguj'

  resources :bookings, only: [:create]
  get 'rezerwacja/:id', to: 'bookings#new', as: 'new_booking'
  post 'rezerwacja/book', to: 'bookings#create'
  get 'profil', to: 'users#show', as: 'profil'
  post 'rejestracja', to: 'users#create', as: 'rejestracja'

  # pracownik
  scope :employee do
    get '/', to: 'employee#index', as: 'employee'

    get 'get-movies-list', to: 'employee#movies_list', as: 'employee_movies_list'
    get 'api/tickets', to: 'employee#tickets_api', as: 'employee_tickets_api'
    post 'refund-ticket', to: 'employee#refund_ticket', as: 'employee_refund_ticket'

    # seans
    post 'screenings/add', to: 'employee#add_screening', as: 'employee_add_screening'
    post 'screenings/edit', to: 'employee#edit_screening', as: 'employee_edit_screening'
    post 'screenings/delete', to: 'employee#delete_screening', as: 'employee_delete_screening'
  end

  # admin
  get 'admin', to: 'admin/admin#index', as: 'admin'
  namespace :admin do
    root to: 'admin#index'
    resources :movies
    resources :users
    resources :screenings
    resources :halls do
      collection do
        post 'save', to: 'halls#save'
      end
    end
    resources :bookings
    get 'stats', to: 'admin#stats', as: 'stats'
    get 'halls_list', to: 'admin#halls', as: 'halls_list'
    get 'api/chart-data', to: 'admin#chart_data'
  end

  scope :profil do
    post 'cancel-ticket', to: 'users#cancel_ticket', as: 'cancel_ticket'

    post 'change-password', to: 'users#change_password'
    post 'delete-account', to: 'users#destroy'
  end
end