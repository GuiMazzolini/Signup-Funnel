require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module SignupFunnel
  class Application < Rails::Application
    config.load_defaults 7.2
    config.autoload_lib(ignore: %w[assets tasks])
    config.generators.system_tests = nil
    config.generators do |g|
      g.test_framework :rspec
      g.template_engine :haml
      g.stylesheets false
      g.javascripts false
      g.helper false
    end
  end
end
