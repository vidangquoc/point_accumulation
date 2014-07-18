class User < ActiveRecord::Base
   
  validates :full_name, {
    presence: { message: 'Hãy nhập họ tên' }
  }
  
  validates :card_code, {
    presence: { message: 'Mã thẻ không được trống', on: :update },
    uniqueness: {case_sensitive: false, message: 'Mã thẻ này đã được sử dụng'}
  }
  
  validates :account_id, {
    presence: { message: 'Hãy nhập account' },
    uniqueness: {case_sensitive: false, message: 'Account này đã tồn tại'}
  }
  
  validates :card_type_id, {
    presence: { message: 'Hãy chọn loại thẻ' }
  }
  
  belongs_to :card_type
  has_many :additions, dependent: :destroy
  has_many :substractions, dependent: :destroy
  
  before_create :assign_card_code
  
  def assign_card_code
    self.card_code = find_a_valid_card_code
  end
  
  def add_money(amount)
    
    ActiveRecord::Base.transaction do
      
      self.total_money += amount
      self.total_points +=  amount*card_type.factor
      save!
      
      additions.create money_amount: amount, card_factor: card_type.factor, added_points: amount*card_type.factor
      
    end
   
  end
  
  def substract_point(number)
    
    remain_points = self.total_points - number      
    
    raise ArgumentError, 'Total points cannot be negative' if remain_points < 0
    
    ActiveRecord::Base.transaction do
            
      self.total_points = remain_points
      save!
      
      substractions.create substracted_points: number
      
    end
    
  end
  
  private
  
  def find_a_valid_card_code
    
    code = generate_card_code
    
    while ! User.find_by(card_code: code).nil?
      code = generate_card_code
    end
    
    code
    
  end
  
  def generate_card_code
    (card_type ? card_type.card_type_key : '') + (0..9).to_a.sample(6).join()
  end
  
  
end
