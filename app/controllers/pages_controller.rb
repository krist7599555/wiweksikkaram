class PagesController < ApplicationController
  def home
    @syno_files = SynoFile.order(date: :desc).limit(12)
  end

  def console
  end
end
