module ApplicationHelper
  
  def can_update?(model_class)
    can? :update, model_class
  end
  
  def can_destroy?(model_class)
    can? :destroy, model_class
  end
  
  def can_create?(model_class)
    can? :create, model_class
  end
  
  def can_manage?(model_class)
    can? :manage, model_class
  end
  
  def can_read?(model_class)
    can? :read, model_class
  end
     
  def nav_item(text, path, model_class)
    content_tag :li, link_to(text, path), :class=> ( current_page?(path) ? 'active' : '' )  if can_read?(model_class)
  end
  
end
