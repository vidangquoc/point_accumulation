app.factory "Substraction",["$resource", ($resource) ->
  
  $resource "/substractions/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]