module AdminScaffold
  
  class BootstrapGenerator < Rails::Generators::Base
    source_root File.expand_path('../templates', __FILE__)
    
    def bootstrap
      
      copy_file 'assets/images/sort_asc.png', 'app/assets/images/sort_asc.png'
      copy_file 'assets/images/sort_asc_disabled.png', 'app/assets/images/sort_asc_disabled.png'
      copy_file 'assets/images/sort_both.png', 'app/assets/images/sort_both.png'
      copy_file 'assets/images/sort_desc.png', 'app/assets/images/sort_desc.png'
      copy_file 'assets/images/sort_desc_disabled.png', 'app/assets/images/sort_desc_disabled.png'
      
      directory 'assets/javascripts/app', 'app/assets/javascripts/app'
      directory 'assets/javascripts/config', 'app/assets/javascripts/config'
      copy_file 'assets/javascripts/application.js', 'app/assets/javascripts/application.js'
      copy_file 'assets/javascripts/bootstrap.js.coffee', 'app/assets/javascripts/bootstrap.js.coffee'
      
      #copy_file 'assets/stylesheets/application.css.scss', 'app/assets/stylesheets/application.css.scss'
      #copy_file 'assets/stylesheets/customize.css.scss', 'app/assets/stylesheets/customize.css.scss'
      directory 'assets/stylesheets', 'app/assets/stylesheets'
      
      directory 'vendor/assets/javascripts/angular', 'vendor/assets/javascripts/angular'
      
      copy_file 'helpers/application_helper.rb', 'app/helpers/application_helper.rb'
      
      copy_file 'layouts/application.html.erb', 'app/views/layouts/application.html.erb'
      
      copy_file 'controllers/application_controller.rb', 'app/controllers/application_controller.rb'
      
      #copy_file 'migrations/create_administrators.rb', "db/migrate/#{Time.now.to_formatted_s(:number)}_create_administrators.rb"
      #copy_file 'models/administrator.rb', "app/models/administrator.rb"
      
    end
    
  end

end
