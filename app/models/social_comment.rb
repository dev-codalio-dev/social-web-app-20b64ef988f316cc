# frozen_string_literal: true

class SocialComment < ApplicationRecord
  belongs_to :user
  belongs_to :social_post
  belongs_to :organization

  validates :content, presence: true

  rhino_owner :social_post
  rhino_references [ :user, :social_post, :organization ]
end
