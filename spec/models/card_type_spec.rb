require 'spec_helper'

describe CardType do
  
   describe 'Validations' do
    
      it{should validate_presence_of(:card_type_key).with_message('Hãy nhập từ khóa')}
      it{should validate_presence_of(:name).with_message('Hãy nhập tên')}    
      it{should validate_presence_of(:factor).with_message('Hãy nhập hệ số')}
      
      it{should validate_uniqueness_of(:card_type_key).case_insensitive.with_message('Khóa này đã được sử dụng')}
      it{should validate_numericality_of(:factor).with_message('Không hợp lệ')}
      
      it 'ensures that key can be only one letter' do
      
        valid_keys =  ( ('a'..'z').to_a + ('A'..'Z').to_a )
        valid_keys.each do |valid_key|
          should allow_value( valid_key ).for(:card_type_key )
        end
        
        invalid_keys = %w{1 2 3 ,4 5 6 7 8 9 0 ab bc cd}        
        invalid_keys.each do |invalid_key|
          should_not allow_value( invalid_key ).for(:card_type_key )
        end
        
      end
  
end

  describe 'Callbacks' do
    
    context 'before create' do
          
      it 'makes key uppercase' do
       
        card_type = CardType.one factory: [:card_type, card_type_key: 'a']
        card_type.card_type_key.should eq 'A'
       
      end          
      
    end
    
  end

end
