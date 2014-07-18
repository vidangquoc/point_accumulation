require 'spec_helper'

describe Substraction do
  
  describe 'Validations' do
    
    it{should validate_presence_of :user_id}
    it{should validate_presence_of :substracted_points}
  
  end

  describe 'Callbacks' do
    
    describe 'After Destroying' do
      
      it 'rollbacks substracted point' do
        
        user = User.one(factory:[:user, card_type: CardType.one])              
        user.add_money(100000)
        
        original_point = user.total_points
        
        user.substract_point(1.5)
        user.substractions.first.destroy
        
        user.reload.total_points.should eq original_point
                
      end
      
    end
    
  end
  
end
