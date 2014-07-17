app.directive 'serverErrorsTooltip', ->
  
  link: (scope, element, attr) ->
    
    angular.element('<div>').attr('id','error_tooltips_container').appendTo('body') if angular.element('#error_tooltips_container').length == 0
      
    form = element.inheritedData('$formController')
    
    return if !form
      
    scope.$watch attr.serverErrorsTooltip, (errors) ->          
           
      if form.$fields?
        
        for field in form.$fields
          
          $('[name='+field+']', element).tooltip('destroy')
      
      form.$fields = []
      
      form.$serverErrors = {}
      
      if (!errors)
        
        form.$serverInvalid = false
        return;      
      
      form.$serverInvalid = (errors.length > 0)
                   
      for key, messages of errors
                                      
        $('[name='+key+']', element).tooltip('destroy').attr('title', messages[0]).tooltip(trigger:'manual', container: '#error_tooltips_container').tooltip('show')
        
        form.$fields.push(key)
