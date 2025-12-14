# config/initializers/custom_startup_log.rb
require "colorize"

if Rails.env.production?
  Rails.logger.info "🚀 Starting Rails application...".blue

  Rails.logger.info "🟢 Puma version: #{Puma::Const::PUMA_VERSION} (\"#{Puma::Const::CODE_NAME}\")".green
  Rails.logger.info "💎 Ruby version: #{RUBY_VERSION} (#{RUBY_DESCRIPTION})".cyan
  Rails.logger.info "⚙ Max threads: #{Rails.configuration.x.max_threads || 3}".yellow
  Rails.logger.info "🌎 Environment: #{Rails.env}".magenta
  Rails.logger.info "🆔 PID: #{Process.pid}".blue
  Rails.logger.info "🌐 Listening on #{Rails.configuration.x.bind || "http://0.0.0.0:3000"}".green

  # Custom additional logs
  Rails.logger.info "📦 Deploy version: #{File.read(".deploys-version").strip}".cyan
  Rails.logger.info "📝 Loading initial data and seed checks...".yellow
  Rails.logger.info "🎯 All services initialized, ready to serve!".green
end
