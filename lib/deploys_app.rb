module DeploysApp
  API_BASE = "https://api.deploys.app"

  def self.api(method, path, params = {})
    url = path.start_with?("/") ? "#{API_BASE}#{path}" : path
    opts = {
      basic_auth: {
        username: Rails.application.credentials.dig(:deploys_app, :username),
        password: Rails.application.credentials.dig(:deploys_app, :password)
      },
      headers: {"Content-Type" => "application/json"}
    }
    opts[:body] = params.to_json unless params.empty?
    response = HTTParty.send(method, url, opts)
    raise "API Error: #{response.code} #{response.body}" if !response.success?
    res_body = JSON.parse(response.body)
    raise "API Error: #{response.code} #{response.body}" if res_body.has_key?("ok") && res_body["ok"] == "false"
    res_body
  end

  # @return [Deployment]
  def self.get_deployment(project:, location:, name:)
    info = api(:post, "/deployment.get", {
      project: project,
      location: location,
      name: name
    })
    Deployment.new(info["result"])
  end

  class Deployment
    def initialize(info)
      puts JSON.pretty_generate(info)
      @info = info
    end

    # @return [Deployment] self
    def deploy_new_revision
      DeploysApp.api(:post, "/deployment.deploy", **@info)
        .tap { puts JSON.generate(it) }
        .tap { sleep 1 }
      self
    end

    def status
      DeploysApp.api(:get, @info["statusUrl"])
        .tap { puts JSON.generate(it) }
    end

    def ready?
      status["ready"] == 1
    end

    # @return [Deployment] self
    def wait_ready
      sleep 1 while ready? # wait shutdown
      sleep 1 until ready? # wait bootup
      self
    end

    # @return [Deployment] self
    def stream_log
      HTTParty.get(@info["logUrl"], stream_body: true) do |chunk|
        chunk.each_line do |line|
          next unless line.start_with?("data: {") && line.strip.end_with?("}")
          log = JSON.parse(line.sub("data: ", ""))
          if block_given?
            yield log["log"]
          else
            puts log["log"]
          end
        end
        self
      end
    end
  end
end
