FactoryGirl.define do
  
  factory :card_type do
    
    card_type_key 'S'  
    name 'Bạc'
    factor 0.001
    
    factory :card_type_gold do
      card_type_key 'G'  
      name 'Vàng'
      factor 0.0015
    end
    
    factory :card_type_diamond do
      card_type_key 'D'  
      name 'Kim cương'
      factor 0.002
    end
    
  end
  
end