require 'spec_helper'

describe Substraction do
  
  describe 'Validations' do
    
    it{should validate_presence_of :user_id}
    it{should validate_presence_of :substracted_points}
  
  end
  
end
