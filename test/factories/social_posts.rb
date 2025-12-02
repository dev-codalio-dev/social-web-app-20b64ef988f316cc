# frozen_string_literal: true

FactoryBot.define do
  factory :social_post do
    content { "MyText" }
    moderation_status { "MyString" }
    user { nil }
    organization { nil }
  end
end
