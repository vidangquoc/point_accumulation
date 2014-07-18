class CardTypesController < ApplicationController
  
  load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(CardType, params)        



        render json: "{\"card_types\": #{result[:query].to_json()}, \"total_items\": #{result[:count]} }"


        
      end
      
    end
    
  end
  


  def new   
  end
  
  def create    
    respond_with CardType.create(card_type_params)    
  end
  




  def edit    
  end

  def update    
    respond_with CardType.update(params[:id], card_type_params)    
  end
  
  
  
  def destroy
    respond_with CardType.destroy(params[:id])   
  end

  
  
  private
  
  def card_type_params
    params.require(:card_type).permit(:card_type_key,:name,:factor)
  end
    
end
