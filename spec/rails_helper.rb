require "spec_helper"
ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

RSpec.configure do |config|
  config.include FactoryBot::Syntax::Methods
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end
end
