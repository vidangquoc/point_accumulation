class CardType < ActiveRecord::Base
 
  validates :key, {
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
  
  before_create :uppercase_key

  private
  
  def uppercase_key
    self.key = self.key.upcase
  end
  
end
