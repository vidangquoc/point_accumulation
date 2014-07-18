class Administrator < ActiveRecord::Base
  
  ROLES = {:super => 'Super', :moderator => 'Moderator'}
  
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable, :trackable
  devise :database_authenticatable, :rememberable, :validatable
  
  def super?
    self.role == 'super'
  end
  
  def moderator?
    self.role == 'moderator'
  end       
         
end
