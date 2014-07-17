app.directive 'errorMessage', [ ->
  
  link: (scope, element, attrs) ->
    
    angular.element('<div>').attr('id','error_tooltips_container').appendTo('body') if angular.element('#error_tooltips_container').length == 0        
      
    scope.$watch attrs.errorMessage, (errors) ->
               
      element.tooltip('destroy')
           
      return if (!errors)              
      
      element.attr('title', errors[0]).tooltip(trigger:'manual', container: '#error_tooltips_container').tooltip('show') if errors[0]
                      
    scope.$watch attrs.ngModel, -> element.tooltip('destroy')
    
    element.bind 'focus', ->  element.tooltip('destroy')
] 