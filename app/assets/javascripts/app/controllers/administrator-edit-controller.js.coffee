app.controller "AdministratorEditController", ["$scope", "$window", "Administrator" ,($scope, $window, Administrator) ->
    
  $scope.save_and_continue = ->        
    
    $scope.back_to_list = false
    
    $scope.update()
    
    
  $scope.save_and_back_to_list = ->
    
    $scope.back_to_list = true
    
    $scope.update()
    
                            
  $scope.update = ->
    
    $scope.saving = true
          
    Administrator.update id: $scope.administrator.id, administrator: $scope.administrator
    
    , (response) ->          
      
      if $scope.back_to_list
    
        $window.location.href = "/administrators"
        
      else
        
        $scope.saving = false
                  
    , (response) ->
      
      $scope.saving = false
      
      $scope.errors=response.data.errors
      
      
  $scope.reset = ->
    
    $scope.administrator = angular.copy($scope.original_administrator)
    
]