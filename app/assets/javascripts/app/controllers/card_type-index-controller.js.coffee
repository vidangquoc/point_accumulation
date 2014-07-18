app.controller "CardTypeIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "CardType", ($scope, $window, $http, storage, itemsPerPage, CardType) ->        
  
  storage.bind( $scope, 'params', { storeName: $window.location.pathname + '_list_params', defaultValue: { perPage: itemsPerPage, currentPage: 1, sorting: {column: '', order: '' }, search:{} } } )
  
  $scope.selectedPage = $scope.params.currentPage
  
  $scope.search_params = $scope.params.search
    
  $scope.changePage = (pageNo) ->
    
    $scope.params.currentPage = pageNo
    
    $scope.list()
  
  
  $scope.search = ->
    
    $scope.params.search = $scope.search_params
         
    $scope.params.currentPage = $scope.selectedPage = 1
    
    $scope.list()
    
    
  $scope.sort = (sorted_column, order) ->
    
    $scope.params.sorting.column = sorted_column
    
    $scope.params.sorting.order = order
    
    $scope.params.currentPage = $scope.selectedPage = 1
         
    $scope.list()
     
     
  $scope.list = ->
    
    params = {
      
      page: $scope.params.currentPage
      
      per_page: $scope.params.perPage
      
      sorted_column: $scope.params.sorting.column
      
      sorting_order: $scope.params.sorting.order
      
      search: JSON.stringify($scope.params.search)
      
    }
    
    $scope.busy = true
    
    $scope.edited_card_type_id = null
    
    CardType.list params, (response) ->
      
      $scope.busy = false
      
      $scope.card_types = response.card_types
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      CardType.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_card_type = angular.copy($scope.new_card_type)
    
    $scope.edited_card_type_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    CardType.save {}, card_type: $scope.active_card_type

    , (response) ->
      
      $scope.active_card_type = angular.copy($scope.new_card_type)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.card_type_errors=response.data.errors
  
  
  $scope.edit = (card_type_id) ->
    
    $scope.edited_card_type_id = card_type_id        
    
    $scope.active_card_type = angular.copy( (card_type for card_type in $scope.card_types when card_type.id is card_type_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    CardType.update id: $scope.active_card_type.id, card_type: $scope.active_card_type
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_card_type_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.card_type_errors=response.data.errors




]