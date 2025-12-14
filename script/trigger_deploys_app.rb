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
    .tap { puts "⚡ Deploying new revision...".yellow }
    .deploy_new_revision
    .tap { puts "✅ Deployment complete.".green }
    .tap { puts "⚡ Initialize pod...".yellow }
    .wait_ready
    .tap { puts "🟢 Pod ready.".green }
    .stream_log

end
