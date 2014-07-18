require 'spec_helper'

describe Addition do
  
  describe 'Validations' do
    
    it{should validate_presence_of :user_id}
    it{should validate_presence_of :money_amount}
    it{should validate_presence_of :card_factor}
    it{should validate_presence_of :added_points}
    
  end
  
  describe 'Callbacks' do
    
    describe 'After Destroying' do
      
      it 'rollbacks added point and added amount of money' do
        
        user = User.one(factory:[:user, card_type: CardType.one(factory:[:card_type, factor:0.0015])])
        origins = [user.total_money, user.total_points]
        
        user.add_money(1000)
        user.additions.first.destroy
        
        user.reload
        [user.total_money, user.total_points].should eq origins
                
      end
      
    end
    
  end
  
end
