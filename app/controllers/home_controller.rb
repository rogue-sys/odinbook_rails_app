class HomeController < ApplicationController
  def index
    @posts = Post.includes(:user).order(created_at: :desc)
    @post = Post.new
  end
end
