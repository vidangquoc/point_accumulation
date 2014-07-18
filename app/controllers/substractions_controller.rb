class SubstractionsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Substraction, params)        

      

        render json: "{\"substractions\": #{ result[:query].includes(:user).to_json( :include=>{ :user => { :only => [:id, :account_id] } }  ) }, \"total_items\": #{result[:count]}}"    


        
      end
      
    end
    
  end
  


  
  
  def destroy
    respond_with Substraction.destroy(params[:id])   
  end

  
  
  private
  
  def substraction_params
    params.require(:substraction).permit()
  end
    
end
