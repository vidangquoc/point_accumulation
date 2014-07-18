class Ability
  include CanCan::Ability

  def initialize(admin)
    
    admin ||= Administrator.new # guest user (not logged in)
    if admin.super?
      can :manage, :all
    elsif admin.moderator?
      can :manage,[User, Substraction, Addition]
      #cannot :activate, Lesson
    end
    
  end
end
