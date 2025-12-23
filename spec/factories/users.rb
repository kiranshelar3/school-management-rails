# spec/factories/users.rb
FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password" }
    name { "Test User" }

    trait :admin do
      after(:create) { |user| user.add_role(:admin) }
    end

    trait :school_admin do
      school
      after(:create) { |user| user.add_role(:school_admin) }
    end

    trait :student do
      school
      after(:create) { |user| user.add_role(:student) }
    end
  end
end