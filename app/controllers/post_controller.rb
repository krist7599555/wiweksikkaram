class PostController < ApplicationController
  def index
    @posts = load_posts
  end

  def show
    posts = load_posts
    chapter_id = params[:id].to_i
    @post = posts.find { |p| p["chapter"] == chapter_id }
  end

  private

  def load_posts
    Rails
      .public_path.join("dekd", "output.json")
      .then { |it| File.read it }
      .then { |it| JSON.parse it }
  end
end
