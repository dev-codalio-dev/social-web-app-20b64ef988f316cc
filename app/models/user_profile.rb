# frozen_string_literal: true

class UserProfile < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  has_one_attached :avatar

  rhino_owner :organization
  rhino_references [ :user, :organization ]
end
