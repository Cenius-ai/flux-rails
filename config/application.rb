# frozen_string_literal: true

require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "propshaft"

Bundler.require(*Rails.groups)

module Flux
  class Application < Rails::Application
    config.load_defaults 7.2

    config.active_support.to_time_preserves_timezone = :zone

    config.autoload_lib(ignore: %w[assets tasks])

    # Dev fallback for secret_key_base so the app boots with zero env set.
    config.secret_key_base = ENV.fetch("SECRET_KEY_BASE") {
      if Rails.env.production?
        raise "SECRET_KEY_BASE must be set in production"
      else
        "cenius-dev-b8e37f1a6c9d4e2f"
      end
    }
  end
end
