app.directive 'asDialog', [ '$http', ($http)->
  
  restrict: 'E',
  transclude: true,
  scope: {},
  template: '<div ng-transclude></div>',
  link: (scope, element) ->
    scope.name = 'Jeff';
  
]