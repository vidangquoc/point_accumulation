module AdminScaffold
  
  class ManifestGenerator < Rails::Generators::Base
    
    source_root File.expand_path('../templates', __FILE__)
    
    def generate_manifest
      
      template 'manifest.yml.erb', 'config/admin_scaffold/manifest_dump.yml'
      
    end
  
    private
    
    def model_names
      
      file_names = Dir['app/models/*']
      
      base_names = file_names.map{|file_name| File.basename(file_name, '.rb')}
      
      base_names.select{|base_name|
        
        model_class = base_name.camelcase.constantize rescue nil.class
        
        model_class < ActiveRecord::Base && (model_class.column_names.any? rescue false)
        
      }
      
    end
    
    def columns_for_list(model_name)
      column_names(model_name) - excluded_columns_for_list
    end
    
    def customized_columns_for_list(model_name)
      
      customized_columns = {}
      
      columns_for_list(model_name).each do |column_name|          
        
        if text_column?(model_name, column_name)
          
          customized_columns[column_name] = {'sortable' => false}
        
        elsif boolean_column?( model_name, column_name )                  
          
          customized_columns[column_name] = {'value_type' => 'boolean'}
          
        end
        
      end
      
      customized_columns
      
    end
    
    def columns_for_form(model_name)
      column_names(model_name) + attr_accessor_attributes(model_name) - excluded_columns_for_form
    end
    
    def customized_columns_for_form(model_name)
      
      customized_columns = {}
          
      columns_for_form(model_name).each do |column_name|
        
        if text_column?(model_name, column_name)
          
          customized_columns[column_name] = {'field_type' => 'wysiwyg'}
        
        elsif password_column?(column_name)                   
          
           customized_columns[column_name] = {'field_type' => 'password'}
          
        elsif boolean_column?(model_name, column_name)
          
          customized_columns[column_name] = {'field_type' => 'checkbox'}
          
        elsif date_column?(model_name, column_name)
          
          customized_columns[column_name] = {'field_type' => 'date'}
          
        end        
        
      end        
      
      customized_columns
      
    end
    
    def column_names(model_name)
      model_name.camelcase.constantize.column_names
    end
    
    def attr_accessor_attributes(model_name)
      
      model_class(model_name).public_instance_methods(false).select do |method|
        method != :== &&
        method != :! &&
        model_class(model_name).instance_methods.include?(:"#{method}=") &&
        method !~ /(^before_add_for_)|(^after_add_for_)|(^before_remove_for_)|(^after_remove_for_)/
      end.map(&:to_s)
      
    end
    
    def excluded_columns_for_form
      [     
       'created_at',
       'updated_at',
       'created_on',
       'updated_on',                
       'confirmed_at',
       'status'
       ] + common_excluded_columns()
    end
    
    def excluded_columns_for_list
      [       
      ] + common_excluded_columns()
    end
    
    def common_excluded_columns
      [
       'id',
       'type',
       'hashed_password',
       'password_digest',
       'salt',
       'confirmation_hash',
       'confirmation_token'
      ]
    end
    
    def model_class(model_name)
      model_name.camelcase.constantize
    end
    
    def text_column?(model_name, column_name)
      column_type(model_name, column_name) == :text
    end
    
    def boolean_column?(model_name, column_name)
      column_type(model_name, column_name) == :boolean
    end
    
    def password_column?(column_name)
      ['password', 'password_confirmation', 'pwd', 'pwd_confirmation', 'pin'].include? column_name
    end
    
    def date_column?(model_name, column_name)
      column_type(model_name, column_name) == :date
    end        
    
    def column_type(model_name, column_name)
      model_class(model_name).columns_hash[column_name].type rescue nil
    end
    
    #def presentation_method_of_belongs_to_association(foreign_key)
    #  
    #  associate_class = belongs_to_associations[foreign_key][:class_name].constantize
    #  
    #  if associate_class.public_instance_methods(false).include? :to_label        
    #    'to_label'
    #  elsif associate_class.column_names.include? 'name'
    #    'name'
    #  elsif associate_class.column_names.include? associate_class.table_name.singularize
    #    associate_class.table_name.singularize
    #  else
    #    'id'
    #  end
    #  
    #end
    
    
  end

end