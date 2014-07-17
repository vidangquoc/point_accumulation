app.controller "UserIndexController", ["$scope", "$window", "$http", '$modal', "storage", "itemsPerPage", "User", ($scope, $window, $http, $modal, storage, itemsPerPage, User) ->        
  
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
    
    $scope.edited_user_id = null
    
    User.list params, (response) ->
      
      $scope.busy = false
      
      $scope.users = response.users
      
      console.log $scope.users.length
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      User.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_user = angular.copy($scope.new_user)
    
    $scope.edited_user_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    User.save {}, user: $scope.active_user

    , (response) ->
      
      $scope.active_user = angular.copy($scope.new_user)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.user_errors=response.data.errors
  
  
  $scope.edit = (user_id) ->
    
    $scope.edited_user_id = user_id        
    
    $scope.active_user = angular.copy( (user for user in $scope.users when user.id is user_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    User.update id: $scope.active_user.id, user: $scope.active_user
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_user_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.user_errors=response.data.errors
      
  
  $scope.open_add_money_dialog = (user)->
    
    $scope.user_to_add_money = user
    
    $scope.added_money = ''
    
    $scope.show_added_money_message = false
    
    $('#addMoneyModal').modal().modal('show')
    
  $scope.add_money = ()->
    
    if $scope.added_money == ''
      
      $scope.show_added_money_message = true
      
      return
          
    jQuery.ajax
    
      method: 'post'
      url: '/users/' + $scope.user_to_add_money.id + '/add_money'
      data: $.param({amount:$scope.added_money})
      
    .success (response)->
      
      $('#addMoneyModal').modal('hide')
      
      $scope.added_money = ''
           
      for user, index in $scope.users when user.id == $scope.user_to_add_money.id
               
        $scope.users[index] = response
      
      $scope.$digest() 
    
    
  $scope.open_subtract_point_dialog = (user)->
    
    $scope.user_to_subtract_point = user
    
    $scope.substracted_point = ''
    
    $scope.show_substracted_point_message = false
    
    $('#subtractPointModal').modal().modal('show')
    
    
  $scope.subtract_point = ()->
    
    if $scope.substracted_point == ''
      
      $scope.show_substracted_point_message = true
      
      return
    
    jQuery.ajax
    
      method: 'post'
      url: '/users/' + $scope.user_to_subtract_point.id + '/substract_point'
      data: $.param({amount:$scope.substracted_point})
      
    .success (response)->
      
      $('#subtractPointModal').modal('hide')          
           
      for user, index in $scope.users when user.id == $scope.user_to_subtract_point.id
               
        $scope.users[index] = response
      
      $scope.$digest()
                  
]