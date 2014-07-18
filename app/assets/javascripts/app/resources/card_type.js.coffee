app.factory "CardType",["$resource", ($resource) ->
  
  $resource "/card_types/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]