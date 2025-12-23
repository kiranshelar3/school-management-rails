# spec/factories/schools.rb
FactoryBot.define do
  factory :school do
    name { "Test School" }
    address { "123 Test Street" }
  end
end