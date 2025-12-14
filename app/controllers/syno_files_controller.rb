class SynoFilesController < ApplicationController
  before_action :set_syno_file, only: %i[show edit update destroy]

  # GET /syno_files
  def index
    @syno_files = SynoFile.order(date: :desc)
  end

  # GET /syno_files/1
  def show
  end

  def stream
    file = SynoFile.find(params[:id])
    url = file.direct_link

    range_header = request.headers["Range"]

    from = 0
    to = file.size_byte - 1

    if range_header.present?
      matches = range_header.match(/bytes=(\d+)-(\d*)/)
      from = matches[1].to_i
      to = matches[2].present? ? matches[2].to_i : to
    end

    length = to - from + 1

    response.status = 206
    response.headers["Content-Type"] = "audio/mpeg"
    response.headers["Accept-Ranges"] = "bytes"
    response.headers["Content-Range"] = "bytes #{from}-#{to}/#{file.size_byte}"
    response.headers["Content-Length"] = length.to_s
    response.headers["Cache-Control"] = "no-cache"

    self.response_body = Enumerator.new do |y|
      conn = Faraday.new do |f|
        f.adapter Faraday.default_adapter
      end

      conn.get(url) do |req|
        req.headers["Range"] = "bytes=#{from}-#{to}"
        req.headers["Cookie"] = Syno::COOKIE
        req.options.on_data = proc do |chunk, _|
          y << chunk
        end
      end
    end
  rescue => e
    Rails.logger.error e.message
    response.stream.close
  end

  # GET /syno_files/new
  def new
    @syno_file = SynoFile.new
  end

  # GET /syno_files/1/edit
  def edit
    raise Net::HTTPMethodNotAllowed
  end

  # POST /syno_files
  def create
    raise Net::HTTPMethodNotAllowed
    # @syno_file = SynoFile.new(syno_file_params)

    # if @syno_file.save
    #   redirect_to @syno_file, notice: "Syno file was successfully created."
    # else
    #   render :new, status: :unprocessable_content
    # end
  end

  # PATCH/PUT /syno_files/1
  def update
    raise Net::HTTPMethodNotAllowed
    # if @syno_file.update(syno_file_params)
    #   redirect_to @syno_file, notice: "Syno file was successfully updated.", status: :see_other
    # else
    #   render :edit, status: :unprocessable_content
    # end
  end

  # DELETE /syno_files/1
  def destroy
    raise Net::HTTPMethodNotAllowed
    # @syno_file.destroy!
    # redirect_to syno_files_path, notice: "Syno file was successfully destroyed.", status: :see_other
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_syno_file
    @syno_file = SynoFile.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def syno_file_params
    params.expect(syno_file: [:syno_id, :date, :title, :deprecated_id, :detail, :exist, :file_name, :filetype, :folder, :folder_name, :full_path, :location, :quickconnect_link, :size_byte, :size_human, :schedule_time])
  end
end
