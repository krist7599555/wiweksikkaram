# frozen_string_literal: true

# Add your own tasks in files placed in lib/tasks ending in .rake,
# for example lib/tasks/capistrano.rake, and they will automatically be available to Rake.

require_relative "config/application"

Rails.application.load_tasks

task(:dev) { sh("bin/dev") }
task build: "podman:build"
task run: "podman:run"
task push: "podman:push"
task format: "standard:fix"
task deploy: [ "build", "push" ]
task(:inc_version) { sh("echo $(( $(cat .deploys-version) + 1 )) > .deploys-version") }
# https://github.com/fly-apps/dockerfile-rails?tab=readme-ov-file
task(:dockerfile) { sh("bin/rails generate dockerfile --cache --root --sqlite3 --nproc 4") }

IMAGE = "wiwek"
REGISTRY = "registry.deploys.app/wiwek"
REMOTE_IMAGE = "#{REGISTRY}/wiwek"

namespace :podman do
  desc "Build the Podman image"
  task :build_amd do
    sh "podman build --platform linux/amd64 -t #{IMAGE}:amd64 ."
  end

  desc "Build the Podman image"
  task :build_arm do
    sh "podman build --platform linux/arm64 -t #{IMAGE}:arm64 ."
  end

  desc "Build the Podman image"
  task build: [ "podman:build_amd", "podman:build_arm" ] do
  end

  desc "Push the built Podman image to registry"
  task push: :environment do
    username = Rails.application.credentials.dig(:deploys_app, :username)
    password = Rails.application.credentials.dig(:deploys_app, :password)
    ver = sh "cat .deploys-version"
    puts ver
    sh "podman login registry.deploys.app -u #{username} -p #{password}"
    sh "podman tag #{IMAGE}:amd64 #{REMOTE_IMAGE}"
    sh "podman push #{REMOTE_IMAGE}"
    sh "echo deploy version #{ver} pushed to #{REMOTE_IMAGE}"
  end

  desc "Run"
  task :run do
    arch = `arch`
    puts "Arch = #{arch}"
    # secret_key_base = Rails.application.credentials.dig(:secret_key_base)
    sh "podman run -e RAILS_MASTER_KEY=$(cat ./config/master.key) -p 8080:3001 #{IMAGE}:#{arch}"
  end

  desc "Run"
  task :runbuild, [ :build_arm ] do
    arch = `arch`
    puts "Arch = #{arch}"
    Rake::Task[arch.include?("arm64") ? "podman:build_arm" : "podman:build_amd"].invoke
    sh "open http://localhost:8080"
    sh "podman run -e RAILS_MASTER_KEY=$(cat ./config/master.key) -p 8080:3001 #{IMAGE}:#{arch}"
  end
end
