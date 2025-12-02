# frozen_string_literal: true

FactoryBot.define do
  factory :user_profile do
    bio { "MyText" }
    user { nil }
    organization { nil }
  end
end
