require 'spec_helper'

describe Addition do
  
  describe 'Validations' do
    
    it{should validate_presence_of :user_id}
    it{should validate_presence_of :money_amount}
    it{should validate_presence_of :card_factor}
    it{should validate_presence_of :added_points}
    
  end
  
end
