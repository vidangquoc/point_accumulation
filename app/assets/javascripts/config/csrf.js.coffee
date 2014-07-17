app.config ["$httpProvider", ($httpProvider) ->
  
  $httpProvider.defaults.headers.common["X-CSRF-TOKEN"] = $("meta[name=\"csrf-token\"]").attr("content")

]