# spec/factories/enrollments.rb
FactoryBot.define do
  factory :enrollment do
    user
    batch
    status { "pending" }
    progress { 0 }
  end
end