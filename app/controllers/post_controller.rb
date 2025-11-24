class PostController < ApplicationController
  def index
    @posts = DekdPost.all
  end

  def show
    @post = DekdPost.find(params[:id])
  end
end
