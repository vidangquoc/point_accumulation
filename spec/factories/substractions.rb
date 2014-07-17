# Read about factories at https://github.com/thoughtbot/factory_girl

FactoryGirl.define do
  factory :substraction do
    user_id 1
    substracted_points 1
    reason "MyString"
  end
end
