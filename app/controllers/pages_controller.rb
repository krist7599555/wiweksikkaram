class PagesController < ApplicationController
  def home
    @posts = DekdPost.all
  end
end
