# spec/factories/courses.rb
FactoryBot.define do
  factory :course do
    name { "Mathematics" }
    description { "Grade 10 Math" }
    school
  end
end