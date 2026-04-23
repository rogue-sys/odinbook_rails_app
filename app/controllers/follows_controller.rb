class FollowsController < ApplicationController
  def create
    user = User.find(params[:followed_id])

    follow = current_user.sent_follows.find_or_initialize_by(followed: user)

    if follow.new_record?
      follow.status = :pending
      follow.save
    end

    redirect_back fallback_location: users_path
  end

  def update
    follow = current_user.received_follows.find(params[:id])
    follow.update(status: :accepted)

    redirect_back fallback_location: users_path
  end

  def destroy
    follow = Follow.find(params[:id])

    if follow.follower == current_user || follow.followed == current_user
      follow.destroy
    end

    redirect_back fallback_location: users_path
  end
end