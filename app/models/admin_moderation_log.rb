# frozen_string_literal: true

class AdminModerationLog < ApplicationRecord
  belongs_to :admin_user, class_name: "User"
  belongs_to :social_post, optional: true
  belongs_to :social_comment, optional: true
  belongs_to :organization

  validates :action, presence: true

  rhino_owner :organization
  rhino_references [ :admin_user, :social_post, :social_comment, :organization ]
end
