class CardType < ActiveRecord::Base
    
  validates :card_type_key, {
    presence: { message: 'Hãy nhập từ khóa' },
    uniqueness: {case_sensitive: false, message: 'Khóa này đã được sử dụng'},
    format: {with: /\A[a-zA-Z]\z/, message: 'Khóa chỉ có thể là một kí tự'}
  }
  
  validates :name, {
    presence: { message: 'Hãy nhập tên' }
  }
  
  validates :factor, {
    presence: { message: 'Hãy nhập hệ số' },
    numericality: {message: 'Không hợp lệ'}
  }
  
  has_many :users, dependent: :restrict_with_exception
  
  before_create :uppercase_key

  private
  
  def uppercase_key
    self.card_type_key = self.card_type_key.upcase
  end
  
end
