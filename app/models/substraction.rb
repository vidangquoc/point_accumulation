class Substraction < ActiveRecord::Base
  validates :user_id, :substracted_points, presence: true
  
  belongs_to :user
  
  after_destroy :rollback_subtracted_points
  
  private
  
  def rollback_subtracted_points   
    if !user.nil?
      user.total_points += self.substracted_points
      user.save!(:validate => false)     
    end
  end
  
end
