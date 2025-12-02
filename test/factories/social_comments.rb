# frozen_string_literal: true

FactoryBot.define do
  factory :social_comment do
    content { "MyText" }
    user { nil }
    social_post { nil }
    organization { nil }
  end
end
