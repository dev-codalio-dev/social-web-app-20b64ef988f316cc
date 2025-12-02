# frozen_string_literal: true

class SocialPost < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  has_many :social_likes, dependent: :destroy
  has_many :social_comments, dependent: :destroy
  has_many_attached :images

  validates :content, presence: true

  enum :moderation_status, { pending: "pending", approved: "approved", rejected: "rejected" }

  rhino_owner :organization
  rhino_references [ :user, :organization ]
end
