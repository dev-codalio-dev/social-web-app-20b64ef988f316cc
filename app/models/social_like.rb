# frozen_string_literal: true

class SocialLike < ApplicationRecord
  belongs_to :user
  belongs_to :social_post
  belongs_to :organization

  validates :user_id, uniqueness: { scope: :social_post_id }

  rhino_owner :social_post
  rhino_references [ :user, :social_post, :organization ]
end
