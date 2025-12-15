# frozen_string_literal: true

require "httparty"
require "json"
require_relative "../config/environment"
require_relative "../lib/deploys_app"

if __FILE__ == $PROGRAM_NAME
  DeploysApp
    .tap { puts "🚀 Get deployment info".blue }
    .get_deployment(
      project: "wiweksikkaram",
      location: "gke.cluster-rcf2",
      name: "rails"
    )
    .tap { puts "🚀 Logs".blue }
    .stream_log

end
