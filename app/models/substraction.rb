class Substraction < ActiveRecord::Base
  validates :user_id, :substracted_points, presence: true
end
