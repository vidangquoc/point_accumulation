app.factory "User",["$resource", ($resource) ->
  
  $resource "/users/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]