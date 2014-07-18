class ApplicationController < ActionController::Base
  
  #protect_from_forgery
  
  alias_method :current_user, :current_administrator
  
  before_action :authenticate_administrator!
    
  respond_to :json, :html
   
  before_filter do # fix for cancan issue with strong paramters, refer https://github.com/ryanb/cancan/issues/835#issuecomment-18663815
    resource = controller_path.singularize.gsub('/', '_').to_sym
    method = "#{resource}_params"
    params[resource] &&= send(method) if respond_to?(method, true)
  end
  
  def search(model_class, params)      
    
    query = model_class
    
    params[:search].each do |column, value|
      
      if ! value.blank?      
      
        if [:string, :text].include? model_class.columns_hash[column].type
          
          query = query.where ["#{column} like ?", "%#{value}%"]
          
        else
          
          query = query.where ["#{column} = ?", value]
          
        end
        
      end
            
    end
    
    count = query.count
    
    query = query.order("#{params[:sorted_column]} #{ params[:sorting_order].to_i == 1 ? 'ASC' : 'DESC' }") if ! params[:sorted_column].blank?    
    
    query = query.offset( params[:per_page].to_i*(params[:page].to_i - 1) ).limit( params[:per_page].to_i ) if ! params[:per_page].blank?
    
    {query: query, count: count}
    
  end
  
  private
  
  def cancan_fix
    resource = controller_path.singularize.gsub('/', '_').to_sym
    method = "#{resource}_params"
    params[resource] &&= send(method) if respond_to?(method, true)
  end
  
end
