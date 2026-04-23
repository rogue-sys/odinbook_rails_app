class Follow < ApplicationRecord
  belongs_to :follower, class_name: "User", foreign_key: "follower_id"
  belongs_to :followed, class_name: "User", foreign_key: "followed_id"

  enum :status, { pending: 0, accepted: 1 }

  validates :follower_id, uniqueness: { scope: :followed_id }

  validate :cannot_follow_self

  private

  def cannot_follow_self
    errors.add(:base, "Cannot follow yourself") if follower_id == followed_id
  end
end