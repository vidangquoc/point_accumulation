require_relative 'common.rb'
require_relative 'index.rb'
require_relative 'form.rb'
require_relative 'association.rb'

module AdminScaffold

  class ScaffoldGenerator < Rails::Generators::Base
    
    include AdminScaffold::Common
    include AdminScaffold::Association
    include AdminScaffold::Index
    include AdminScaffold::Form    
    
    source_root File.expand_path('../templates', __FILE__)
    argument :resource_name, :type => :string
    #class_option :manifest, :aliases => "-m", :type => :boolean, :default => false, :desc => "Specify what columns to be included using file config/ng_scaffold/manifest.yml"
        
    def generate_scaffold
      copy_files
      create_routes      
    end
    
    private
    
    def copy_files
      
      template "views/index.html.erb", "app/views/#{resource_plural}/index.html.erb"
      template "javascripts/resource-index-controller.js.coffee.erb", "app/assets/javascripts/app/controllers/#{resource_singular}-index-controller.js.coffee"
      ##
      if generate_new_form?
        template "views/new.html.erb",   "app/views/#{resource_plural}/new.html.erb"
        template "javascripts/resource-new-controller.js.coffee.erb", "app/assets/javascripts/app/controllers/#{resource_singular}-new-controller.js.coffee"
      end      
      if generate_edit_form?
        template "views/edit.html.erb",  "app/views/#{resource_plural}/edit.html.erb"
        template "javascripts/resource-edit-controller.js.coffee.erb", "app/assets/javascripts/app/controllers/#{resource_singular}-edit-controller.js.coffee"
      end
      if generate_either_form?        
        template "views/_form.html.erb", "app/views/#{resource_plural}/_form.html.erb"
      end
      #
      template "javascripts/resource.js.coffee.erb", "app/assets/javascripts/app/resources/#{resource_singular}.js.coffee"     
      ##
      template "ruby/resource_controller.rb.erb", "app/controllers/#{resource_plural}_controller.rb"
      
    end
     
    def create_routes
     
      if list_has_position_indicator_column?
        insert_into_file 'config/routes.rb', "\n  resources :#{resource_plural} do\n    put :move_up\n  end\n", :after => /Application.routes.draw +do *\n/
      else
        insert_into_file 'config/routes.rb', "\n  resources :#{resource_plural}\n", :after => /Application.routes.draw +do *\n/
      end
      
    end
                      
  end    
  
end