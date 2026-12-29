source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.2"

gem "bcrypt", "~> 3.1.7"
gem "bootsnap", require: false
gem "json", "~> 2.7"
gem "jwt", "~> 2.7"
gem "kaminari", "~> 1.2"
gem "pg", "~> 1.5"
gem "puma", "~> 6.4"
gem "rack-cors"
gem "rails", "~> 7.1.3"
gem "redis", "~> 5.0"
gem "sidekiq", "~> 7.2"

group :development, :test do
  gem "debug", platforms: %i[mri windows]
  gem "factory_bot_rails"
  gem "faker"
  gem "rspec-rails", "~> 6.1"
end

group :development do
  gem "listen", "~> 3.8"
  gem "rubocop-rails", require: false
end
