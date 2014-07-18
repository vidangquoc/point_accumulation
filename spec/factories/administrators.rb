# Read about factories at https://github.com/thoughtbot/factory_girl

FactoryGirl.define do
  factory :administrator do
    
    email 'lucminhtruong@gmail.com'
    password 'truongdaica.truongdaica'
    role 'super'
    
    factory :moderator do
      email 'dangquocvi@gmail.com'
      password 'vidaica.vidaica'
      role 'moderator'
    end
    
  end
end
