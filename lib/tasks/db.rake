# coding: UTF-8

namespace :db do
  
  namespace :development do
    
    desc "Load test data to development database"
    
    task :load => :environment do
      
      ActiveRecord::Base.transaction do
        
        #Administrator.one
        #Administrator.one :factory=>:moderator
                      
        3.CardTypes.serial_update({:key => ['G', 'S', 'D'], :name => ['Vang', 'Bac', 'Kim Cuong']})
        100.times do
          User.one(:girl, factory: [:user, card_type: CardType.a.sample])
        end
     
      end
      
    end
  end
   
end
