class PostsController < ApplicationController
  def index
     following_ids = current_user.sent_follows.accepted.pluck(:followed_id)

  @posts = Post.where(user_id: following_ids + [current_user.id])
               .includes(:user)
               .order(created_at: :desc)

  @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to posts_path
    else
      render :index
    end
  end

  def destroy
    @post = current_user.posts.find(params[:id])
    @post.destroy
    redirect_to posts_path
  end

  private

  def post_params
    params.require(:post).permit(:content)
  end
end