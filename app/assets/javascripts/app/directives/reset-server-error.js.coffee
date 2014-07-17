app.directive 'resetServerError', ->
    
  restrict: 'A'
  
  require: 'ngModel'
  
  link: (scope, elm, attrs) ->      
        
    form = elm.inheritedData('$formController')
          
    return if !form
     
    scope.$watch attrs.ngModel, ->
      
      form.$serverErrors = {} if ! form.$serverErrors?
      
      form.$serverErrors[attrs.name] = {} if !form.$serverErrors[attrs.name]
      
      form.$serverErrors[attrs.name].$invalid = false          
      
      elm.tooltip('destroy') # for error messages shown on tooltips