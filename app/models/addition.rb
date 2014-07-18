class Addition < ActiveRecord::Base
  validates :user_id, :money_amount, :card_factor, :added_points, presence: true
  
  belongs_to :user
  
  after_destroy :rollback_amounts
  
  private
  
  def rollback_amounts
    if !user.nil?
      user.total_points -= added_points
      user.total_money -= money_amount
      user.save!(validate: false)
    end
  end
  
end
