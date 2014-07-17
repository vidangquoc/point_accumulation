app.directive 'sortableHeader', ->
    
  restrict: 'A'
  
  scope:
    
    handler:'&sortingHandler'
    
    sortingData: '=ngModel'
  
  link: (scope, elm, attrs) ->
           
    elm.addClass('sorting')      
    
    if scope.sortingData? && scope.sortingData.column == attrs.sortedColumn
      
      if scope.sortingData.order == 1
        
        elm.addClass('sorting_asc')
        
      else
        
        elm.addClass('sorting_desc')
    
    
    handler = scope.handler()
    
    elm.bind 'click', ->
            
      angular.element('.sorting').not(elm).removeClass('sorting_asc sorting_desc')
                 
      if elm.hasClass 'sorting_asc'
        
        elm.toggleClass 'sorting_asc sorting_desc'
                            
      else if elm.hasClass 'sorting_desc'
        
        elm.toggleClass 'sorting_asc sorting_desc'              
        
      else
        
        elm.addClass 'sorting_asc'
                    
      scope.$apply ->            
        
        order = if elm.hasClass 'sorting_asc' then 1 else 0
        
        handler attrs.sortedColumn, order