class UsersController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(User, params)
      
        users_json = result[:query].includes(:card_type).to_json( :include=>{ :card_type => { :only => [:id, :name] } } )
        
        total_items = result[:count]
           
        render json: %Q<{"users": #{users_json},"total_items":#{total_items}}>
       
      end
      
    end
    
  end
  
  def new   
  end
  
  def create    
    respond_with User.create(user_params)    
  end
  
  def edit    
  end

  def update    
    respond_with User.update(params[:id], user_params)    
  end
    
  def destroy
    respond_with User.destroy(params[:id])   
  end
  
  def add_money
    user = User.find(params[:user_id])
    user.add_money(params[:amount].to_f*1000)
    respond_with user, :include => :card_type   
  end
  
  def substract_point
    user = User.find(params[:user_id])
    user.substract_point(params[:amount].to_f)
    respond_with user, :include => :card_type   
  end
  
  private
  
  def user_params
    params.require(:user).permit(:full_name,:account_id,:card_type_key)
  end
    
end
