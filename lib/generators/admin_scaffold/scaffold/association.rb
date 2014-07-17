module AdminScaffold
  
  module Association
    
    private
    
    def belongs_to_associations
      
      associations = {}
      
      model_class.reflections.keys.each do |key|
        
        reflection = model_class.reflections[key]    
        
        if reflection.macro == :belongs_to
          item = {}
          item[:class_name]   = reflection.class_name.to_s
          item[:foreign_key]  = reflection.options[:foreign_key].nil? ? "#{reflection.class_name.downcase}_id" : reflection.options[:foreign_key].to_s
          item[:name]         = reflection.name.to_s
          item[:conditions]   = reflection.options[:conditions]
          associations[item[:foreign_key]] = item
        end
        
      end
      
      associations
      
    end
    
    def foreign_key?(column_name)
      belongs_to_associations.keys.include? column_name
    end
    
    def belongs_to_association_class_name(foreign_key)
      belongs_to_associations[foreign_key][:class_name]
    end
    
    def belongs_to_association_name(foreign_key)
      belongs_to_associations[foreign_key][:name]
    end
    
    def assoc_classname(foreign_key)
      belongs_to_associations[foreign_key][:class_name]
    end
    
    def assoc_name(foreign_key)
      belongs_to_associations[foreign_key][:name]
    end
    
    def assoc_model(foreign_key)
      assoc_name(foreign_key).downcase
    end
    
    def assoc_class(foreign_key)
      assoc_classname(foreign_key).constantize
    end
    
    def assoc_table(foreign_key)
      assoc_class(foreign_key).table_name
    end
    
    def assoc_db_column?(foreign_key, column_name)
      !!assoc_class(foreign_key).columns_hash[column_name]
    end
    
  end
  
end
