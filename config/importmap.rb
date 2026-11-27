# Importmap keeps the application JavaScript on Rails' asset pipeline without
# requiring a JavaScript package manager.
pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@rails/activestorage", to: "activestorage.esm.js"
