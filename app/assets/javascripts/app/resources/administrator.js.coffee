app.factory "Administrator",["$resource", ($resource) ->
  
  $resource "/administrators/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]