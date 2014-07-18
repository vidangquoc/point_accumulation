app.controller "AdministratorNewController", ["$scope", "$window", "Administrator", ($scope, $window, Administrator) ->
  
    
  $scope.save_and_add_another = ->
    
    $scope.back_to_list = false      
    
    $scope.create()
    
    
  $scope.save_and_back_to_list = ->
  
    $scope.back_to_list = true
    
    $scope.create()
    
  
  $scope.create = ->
    
    $scope.saving = true
   
    Administrator.save {}, administrator: $scope.administrator

    , (response) ->
      
      if $scope.back_to_list
    
        $window.location.href = "/administrators"
          
      else
        
        $scope.saving = false
          
        $scope.administrator = angular.copy($scope.new_administrator)
    
    , (response) ->
      
      $scope.saving = false
      
      $scope.errors=response.data.errors
      
]       