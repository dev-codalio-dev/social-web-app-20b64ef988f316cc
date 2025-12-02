# frozen_string_literal: true

FactoryBot.define do
  factory :social_like do
    user { nil }
    social_post { nil }
    organization { nil }
  end
end
