app.directive 'forceInteger', ->
    
  restrict: 'A'  
  
  link: (scope, elm, attrs) ->                  
    
    elm.bind 'keyup', ->
      
      elm.val( elm.val().replace(/[^0-9]/g,'') )