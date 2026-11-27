source "https://rubygems.org"

ruby "3.4.13"

gem "rails", "= 8.1.4.1"

# KAN-34 will switch the adapter to PostgreSQL. Keep the current SQLite
# configuration bootable until that work is approved.
gem "sqlite3", "~> 2.1"
gem "puma", ">= 6.0"
gem "sprockets-rails"
gem "importmap-rails"
gem "turbo-rails"
gem "jbuilder"
gem "bootsnap", require: false

group :development, :test do
  gem "debug", platforms: %i[mri]
end

group :development do
  gem "web-console", ">= 4.1"
  gem "rack-mini-profiler"
  gem "listen"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

gem "tzinfo-data", platforms: %i[mingw mswin x64_mingw jruby]
