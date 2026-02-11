require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module InventoryApi
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true
    config.autoload_lib(ignore: %w[assets tasks])
    config.active_job.queue_adapter = :sidekiq
    config.generators.system_tests = nil
  end
end
