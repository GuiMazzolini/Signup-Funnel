source "https://rubygems.org"

ruby ">= 3.1.0"

gem "rails", "~> 7.2.0"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 5.0"
gem "propshaft"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "haml-rails"
gem "bootsnap", require: false

group :development, :test do
  gem "debug", platforms: :mri, require: "debug/prelude"
  gem "rspec-rails", "~> 7.0"
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
