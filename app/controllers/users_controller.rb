class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update]
  before_action :correct_user, only: [:edit, :update]

  def index
  # Friends = mutual accepted follows
  following_accepted = current_user.sent_follows.accepted.pluck(:followed_id)
  followers_accepted = current_user.received_follows.accepted.pluck(:follower_id)

  @friends = User.where(id: following_accepted & followers_accepted)

  # Incoming follow requests
  @requests = current_user.received_follows.pending

  # Friend IDs (mutual)
  friend_ids = following_accepted & followers_accepted

  # Suggested users = all except self and friends
  @suggested_users = User.where.not(id: friend_ids + [current_user.id])
end

  def show
  end

  #  Edit page
  def edit
  end

  #  Update profile
  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Profile updated successfully"
    else
      render :edit
    end
  end

  private

  # Set user
  def set_user
    @user = User.find(params[:id])
  end

  # Allow only current user(preventing others editing page)
  def correct_user
    redirect_to root_path, alert: "Not authorized" unless @user == current_user
  end

  # Strong params
  def user_params
    params.require(:user).permit(:first_name, :last_name, :date_of_birth, :gender, :avatar)
  end
end