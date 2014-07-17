app.directive 'asConfirmedClick', [ '$http', ($http)->
  
  link: (scope, element, attrs) ->    
    
    element.bind 'click', ->  alert('I am clicked')
      
      #message = attrs.asConfirmedMessage || "Are you sure?"          
] 