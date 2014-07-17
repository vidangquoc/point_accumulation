module AdminScaffold
  
  module Common
    
    private
    
    def resource_plural
      resource_singular.pluralize
    end
    
    def resource_singular
      resource_name.downcase.underscore
    end
                                    
    def model_class
      resource_singular.camelcase.constantize
    end
    
    def text_column?(column_name)
      model_class.columns_hash[column_name] && model_class.columns_hash[column_name].type == :text
    end
    
    def db_column?(column_name)
      !!model_class.columns_hash[column_name]
    end
    
    def required_column?(column_name)
           
      model_class.validators_on(column_name).any? do |validator|
        validator.class.name =~ %r/Validations::PresenceValidator$/
      end
      
    end
    
    def upload_permited_columns
      
      if list_inline_editable?
        list_form_columns
      else
        postable_form_columns
      end
      
    end
              
    def definitions
      begin
        @manifest_definitions ||= YAML.load(File.read('config/admin_scaffold/manifest.yml'))
      rescue Psych::SyntaxError => e
        puts "Invalid YAML: #{e.message}"
        raise e
      end
    end
    
  end
  
end