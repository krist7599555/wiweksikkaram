require "net/http"
require "json"

class PagesController < ApplicationController
  def home
    @posts = DekdPost.all
  end
end
