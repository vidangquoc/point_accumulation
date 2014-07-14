# Read about factories at https://github.com/thoughtbot/factory_girl

FactoryGirl.define do
  factory :substraction do
    user_id 1
    subtracted_points 1
    reason "MyString"
  end
end
