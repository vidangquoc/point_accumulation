require 'spec_helper'

describe User do
  
  describe 'Validations' do
    
    it { should validate_presence_of(:full_name).with_message('Hãy nhập họ tên') }
    it { should validate_presence_of(:card_code).with_message('Mã thẻ không được trống').on(:update) }
    it {should validate_uniqueness_of(:card_code).case_insensitive.with_message('Mã thẻ này đã được sử dụng')}
    
    it { should validate_presence_of(:account_id).with_message('Hãy nhập account') }
    it {should validate_uniqueness_of(:account_id).case_insensitive.with_message('Account này đã tồn tại')}
    it { should validate_presence_of(:card_type_id).with_message('Hãy chọn loại thẻ') }
        
  end
  
  describe 'Methods' do
    
    before :each do
      @card_type = CardType.one
      @user = User.one.belongs_to @card_type
    end
    
    describe 'assign_card_code' do
      
      it 'generates a code that starts with key of associated card type and ends with 6 digits' do                
        @user.assign_card_code
        @user.card_code.should match(/^#{@user.reload.card_type.card_type_key}\d{6}$/)
      end          
      
    end
    
    describe 'add_money' do
              
      it 'increases the total money amount' do        
        expect{ @user.add_money(1000); @user.reload }.to change(@user, :total_money).by(1000)
      end
      
      it 'increase the total points correctly' do
        expect{ @user.add_money(1000); @user.reload }.to change(@user, :total_points).by(1000*@card_type.factor)
      end
      
      it 'creates an addition item with proper data' do
        @user.add_money(1000)
        addition = @user.additions.first
        addition.should_not be nil
        addition.money_amount.should eq 1000
        addition.card_factor.should eq @card_type.factor
        addition.added_points.should eq 1000*@card_type.factor
      end
      
    end
    
    describe 'substract_point' do
      
      before :each do
        @user.update_attribute :total_points, 10_000        
      end
      
      it 'decreases the total points' do   
        expect{ @user.substract_point(10); @user.reload }.to change(@user, :total_points).by(-10)
      end
      
      it 'raises errors if the subtracted points is large than the current total points' do
        expect{ @user.substract_point(10_001) }.to raise_exception
      end
      
      it 'creates a substraction item with proper data' do
                      
        @user.substract_point(1000)
        substraction = @user.substractions.first
        substraction.should_not be nil
        substraction.substracted_points.should eq 1000
        
      end
      
    end
    
  end
  
  describe 'Callbacks' do
    
    context 'before create' do
          
      it 'create a card code' do
        
        card_type = CardType.one
        user = FactoryGirl.build :user
        user.card_type = card_type
        user.save!
        
        user.card_code.should match(/^#{card_type.card_type_key}\d{6}$/)
        
      end          
      
    end
    
  end
  
end
