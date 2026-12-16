source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.2"

gem "rails", "~> 7.1.3"
gem "pg", "~> 1.5"
gem "puma", "~> 6.4"
gem "bcrypt", "~> 3.1.7"
gem "jwt", "~> 2.7"
gem "rack-cors"
gem "sidekiq", "~> 7.2"
gem "redis", "~> 5.0"
gem "bootsnap", require: false
gem "kaminari", "~> 1.2"

group :development, :test do
  gem "rspec-rails", "~> 6.1"
  gem "factory_bot_rails"
  gem "faker"
  gem "debug", platforms: %i[mri windows]
end

group :development do
  gem "rubocop-rails", require: false
  gem "listen", "~> 3.8"
end
