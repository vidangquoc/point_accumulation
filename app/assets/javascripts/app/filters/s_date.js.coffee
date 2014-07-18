app.filter 's_date', ($filter) ->
  (input, format) ->   
    $filter('date')(new Date(input),format);