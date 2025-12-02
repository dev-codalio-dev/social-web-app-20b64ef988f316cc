# frozen_string_literal: true

FactoryBot.define do
  factory :admin_moderation_log do
    action { "MyString" }
    reason { "MyText" }
    admin_user { nil }
    social_post { nil }
    social_comment { nil }
    organization { nil }
  end
end
