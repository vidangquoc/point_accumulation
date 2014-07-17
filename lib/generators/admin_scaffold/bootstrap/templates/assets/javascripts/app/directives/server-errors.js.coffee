app.directive 'serverErrors', ->
  
  link: (scope, element, attr) ->
    
    form = element.inheritedData('$formController')
    
    return if !form
  
    scope.$watch attr.serverErrors, (errors) ->          
      
      form.$serverErrors = {}
     
      if (!errors)
        
        form.$serverInvalid = false
        return;    
      
      form.$serverInvalid = (errors.length > 0)
                   
      for key, messages of errors
                      
        form.$serverErrors[key] = { $invalid: true, message: messages[0] }
        