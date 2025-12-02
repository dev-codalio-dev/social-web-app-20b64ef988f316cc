# frozen_string_literal: true

class UserFollow < ApplicationRecord
  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"
  belongs_to :organization

  validates :follower_id, uniqueness: { scope: :followed_id }

  rhino_owner :organization
  rhino_references [ :follower, :followed, :organization ]
end
