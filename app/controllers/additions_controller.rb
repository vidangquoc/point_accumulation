class AdditionsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Addition, params)        

      

        render json: "{\"additions\": #{ result[:query].includes(:user).to_json( :include=>{ :user => { :only => [:id, :account_id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with Addition.destroy(params[:id])   
  end

  
  
  private
  
  def addition_params
    params.require(:addition).permit()
  end
    
end
