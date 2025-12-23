# spec/factories/batches.rb
FactoryBot.define do
  factory :batch do
    name { "Batch A 2025" }
    start_date { Date.today }
    end_date { Date.today + 6.months }
    course
  end
end