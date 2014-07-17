FactoryGirl.define do
  
  factory :user do
    
    full_name 'Truong Luc'   
    sequence(:account_id){ |n| "luctruong#{n}" }
    total_points 0
    total_money 0
    card_type_id 0
    
  end
  
end