class AdministratorsController < ApplicationController
  
  load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Administrator, params)        



        render json: "{\"administrators\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with Administrator.create(administrator_params)    
  end
  




  def edit    
  end

  def update    
    respond_with Administrator.update(params[:id], administrator_params)    
  end
  
  
  
  def destroy
    respond_with Administrator.destroy(params[:id])   
  end

  
  
  private
  
  def administrator_params
    params.require(:administrator).permit(:email,:role,:password,:password_confirmation)
  end
    
end
