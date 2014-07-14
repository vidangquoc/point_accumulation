class Addition < ActiveRecord::Base
  validates :user_id, :money_amount, :card_factor, :added_points, presence: true
end
