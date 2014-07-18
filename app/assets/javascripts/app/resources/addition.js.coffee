app.factory "Addition",["$resource", ($resource) ->
  
  $resource "/additions/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]