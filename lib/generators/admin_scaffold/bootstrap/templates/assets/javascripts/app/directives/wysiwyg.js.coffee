app.directive 'wysiwyg', ->
    
  require: '?ngModel'
  
  link: ($scope, elm, attr, ngModel) ->

      ck = CKEDITOR.replace(elm[0])
           
      ck.on 'instanceReady', ->
        
        ck.setData(ngModel.$viewValue)
        
        if attr.width? && attr.height?
          
          ck.resize attr.width, attr.height, true
        
     
      ck.on 'pasteState', ->
        
          $scope.$apply ->
            
              ngModel.$setViewValue(ck.getData())
            
      ngModel.$render = ->
        
          ck.setData(ngModel.$modelValue);
  