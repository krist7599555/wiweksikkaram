# frozen_string_literal: true

require_relative "config/application"
Rails.application.load_tasks

IMAGE    = "wiwek"
REGISTRY = "registry.deploys.app/wiweksikkaram"
REMOTE   = "#{REGISTRY}/#{IMAGE}"

def arch
  `arch`.include?("arm64") ? "arm64" : "amd64"
end

task(:dev)        { sh "bin/dev" }
task(:format)     { sh "standard:fix" }
task(:inc_version) { sh "echo $(( $(cat .deploys-version) + 1 )) > .deploys-version" }
task(:dockerfile) { sh "bin/rails g dockerfile --cache --root --sqlite3 --nproc 4" }

task build:  "podman:build"
task run:    "podman:run"
task push:   "podman:push"
task deploy: %w[podman:build_amd64 podman:login podman:push]

namespace :podman do
  %w[amd64 arm64].each do |a|
    task :"build_#{a}" do
      sh "podman build --platform linux/#{a} -t #{IMAGE}:#{a} ."
    end
  end

  task build: %w[build_amd64 build_arm64]

  task :login do
    creds = Rails.application.credentials.dig(:deploys_app)
    sh "podman login registry.deploys.app -u #{creds[:username]} -p #{creds[:password]}"
  end

  task :push do
    sh "podman tag #{IMAGE}:#{arch} #{REMOTE}"
    sh "podman push #{REMOTE}"
  end

  task :run do
    sh "podman run -e RAILS_MASTER_KEY=$(cat config/master.key) -p 8080:3001 #{IMAGE}:#{arch}"
  end
end
