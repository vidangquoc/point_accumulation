app.directive 'fbutton', ($timeout)->
    
  restrict: 'E'
  
  template: "<button class='{{classes}}' ng-disabled='is_busy'>
              <span ng-show='!is_busy'>{{ready_text}}</span>
              <span ng-show='is_busy'>{{busy_text}}</span>
            </button>"
  
  replace: true
            
  scope:      
    
    busy_text: '@busyText'
    
    ready_text: '@readyText'
    
    click_handler: '&ngClick'
    
    classes: '@class'
    
    is_busy: '=ngModel'    
    
    
  link: (scope, elm, attrs) ->
        
    elm.bind 'click', ->
  
      scope.$apply ->                
          
        scope.click_handler()