module AdminScaffold
  
  module Index
    
    private
    
    def list_inline_editable?
      ! definitions[resource_singular]['list']['form'].nil?
    end
    
    def included_associations
      
      list_foreign_key_columns_with_presentations.map { |column| ":#{assoc_model(column['name'])}" }.join(',')
      
    end
    
    def included_associations_in_json
      
      list_foreign_key_columns_with_presentations.map do |column|
        
        if assoc_db_column?(column['name'], column['presentation'])
        
          ":#{assoc_model(column['name'])} => { :only => [:id, :#{ column['presentation'] }] }"
          
        else
          
          puts column['presentation']
          
          if ! column['presentation'].nil? && column['presentation'] != ''
            ":#{assoc_model(column['name'])} => { :only => [:id], :methods => [:#{ column['presentation'] }] }"
          else
            ":#{assoc_model(column['name'])} => { :only => [:id] }"
          end
                                    
        end
        
      end.join(',')
      
    end
    
    def included_methods          
      
      if list_virtual_columns.any?
        ":methods => [#{ list_virtual_columns.map{|column| ":#{column['name']}" }.join(', ') }]"
      end
      
    end
    
      
    def list_columns
        
      customizations = definitions[resource_singular]['list']['columns']['customize']
      
      definitions[resource_singular]['list']['columns']['order'].delete(' ').split(',').map do |column|
        {
          'name' => column,
          'header' => column.titleize,
          'sortable' => true,
          'value_type'=>'text',
          'presentation' => ''
        }.merge( (customizations.nil? || customizations[column].nil?) ? {} : customizations[column] )
      end           
      
    end
    
    def list_form_columns
      return [] if definitions[resource_singular]['list']['form'].nil?
      definitions[resource_singular]['list']['form']['columns']['active'].delete(' ').split(',')
    end
    
    def list_search_columns
      
      return [] if definitions[resource_singular]['list']['search'].nil?
      
      customizations = definitions[resource_singular]['list']['search']['columns']['customize'] rescue nil
            
      definitions[resource_singular]['list']['search']['columns']['order'].delete(' ').split(',').map do |column|
        {
          
          'name' => column,          
          'presentation' => '',
          'field_type' => 'text'
          
        }.merge( (customizations.nil? || customizations[column].nil?) ? {} : customizations[column] )
      end
      
    end
    
    def list_virtual_columns
      list_columns.select {|column| !db_column?(column['name']) }
    end
    
    def list_foreign_key_columns
      list_columns.select { |column| foreign_key?(column['name']) }
    end
    
    def list_foreign_key_columns_with_presentations
      list_foreign_key_columns{ |column| ! column['presentation'].blank? }
    end
    
    def list_value_group_columns
      list_columns.select { |column| column['value_type'] == 'group' }
    end
    
    def list_search_foreign_key_columns      
      list_search_columns.select { |column| foreign_key?(column['name']) }
    end
    
    def list_search_value_group_columns      
      list_search_columns.select { |column| column['field_type'] == 'value_group' }
    end
    
    def list_form_foreign_key_columns
      list_columns.select { |column| foreign_key?(column['name']) && list_form_columns.include?(column['name']) }
    end
    
    def init_list_associates          
      
      [int_list_associate_columns, init_list_group_columns].join("\n")
      
    end
    
    def int_list_associate_columns
      
      (list_search_foreign_key_columns + list_form_foreign_key_columns).map do |column|       
      
        column_name  = column['name']
        presentation = column['presentation'].blank? ? 'id' :column['presentation']
        
        to_json_hash = assoc_db_column?(column_name, presentation) ? ":only => [:id, :#{presentation}]" : ":only => [:id], :methods=> [:#{presentation}]"
        
        "<input type='hidden' ng-init='#{assoc_model(column_name).pluralize}=<%= #{assoc_classname(column_name)}.all.to_json(#{to_json_hash}) %>' />"
        
      end.join("\n")
      
    end
    
    def init_list_group_columns          
      
      (list_value_group_columns + list_search_value_group_columns)
      .map { |column| {:name => column['name'], :expression =>column['value_group_expression']} }
      .uniq
      .map { |column| "<input type='hidden' ng-init='#{column[:name].pluralize}=<%= #{column[:expression]}.to_json %>' />"}
      .join("\n")          
      
    end      
    
    def list_search_associate_field(column)
      
      column_name = column['name']
      presentation = column['presentation'].blank? ? 'id' : column['presentation']
      associate_model = assoc_model(column_name)
      title = column['title'].blank? ? assoc_classname(column_name).titleize :  column['title']
      
"<select ng-model='search_params.#{column_name}' class='form-control'>
  <option value='' ng-selected='!params.search.#{column_name}'> -- #{title} -- </option>
  <option ng-repeat='#{associate_model} in #{associate_model.pluralize} | orderBy:\"#{presentation }\"'
          value='{{#{associate_model}.id}}'
          ng-selected='#{associate_model}.id==params.search.#{column_name }' >{{#{associate_model}.#{presentation}}}
  </option>
</select>"

    end
    
    def list_search_boolean_field(column)

"<select ng-model='search_params.#{column['name']}' class='form-control'>
  <option value='' ng-selected='!params.search.#{column['name']}'> -- #{column['name'].titleize} -- </option>
  <option value='0' ng-selected='params.search.#{column['name']}==\"0\"' >False</option>
  <option value='1' ng-selected='params.search.#{column['name']}==1' >True</option>
</select>"
            
    end
    
    def list_search_value_group_field(column)

"<select ng-model='search_params.#{column['name']}' class='form-control'>
  <option value='' ng-selected='!params.search.#{column['name']}'> -- #{column['name'].titleize} -- </option>
  <option ng-repeat='(key, value) in #{column['name'].pluralize}'
          value='{{key}}'
          ng-selected='key==params.search.#{column['name']}' >{{value}}
  </option>
</select>"
      
    end
    
    def list_search_text_field(column)
"<input type='text' ng-model='search_params.#{column['name']}' placeholder='#{column['name'].titleize}' class='form-control' />"      
    end
    
    def header_sorting_attrs(column)
      
      if column['sortable']
        
        if foreign_key?(column['name']) && assoc_db_column?(column['name'], column['presentation'])
                              
          return "sortable-header sorting_handler='sort' sorted_column='#{ assoc_table column['name'] }.#{ column['presentation'] }' ng-model='params.sorting'"                    
                    
        end
          
        if !foreign_key?(column['name']) && db_column?(column['name'])
          
          return "sortable-header sorting_handler='sort' sorted_column='#{column['name']}' ng-model='params.sorting'"
          
        end
        
      end           
          
    end      
    
    def list_form_select_field(column)
      
      column_name = column['name']
      presentation = column['presentation'].blank? ? 'id' :column['presentation']
      associate_model = assoc_model(column_name)
      
"<select  #{list_form_common_field_attrs(column)} >
  <option value='' ng-selected='!active_#{associate_model}.#{column_name}'> -- #{associate_model.titleize} -- </option>
  <option ng-repeat='#{associate_model} in #{associate_model.pluralize} |orderBy:\"#{presentation}\"'
          value='{{#{associate_model}.id}}'
          ng-selected='#{associate_model}.id==active_#{resource_singular}.#{column['name']}' >{{#{associate_model}.#{presentation}}}
  </option>
</select>"
    end
    
    def list_form_value_group_field(column)
      
      column_name = column['name']      
      
"<select #{list_form_common_field_attrs(column)} >
  <option value='' ng-selected='!active_#{resource_singular}.#{column_name}'> -- #{column_name.titleize} -- </option>
  <option ng-repeat='(key, value) in #{column_name.pluralize}' value='{{key}}' ng-selected='key==active_#{resource_singular}.#{column_name}' >{{value}}</option>
</select>"
    
    end
    
    def list_form_boolean_field(column)
"<input type='checkbox' #{list_form_common_field_attrs(column,[:error])} ng-checked='active_#{resource_singular}.#{column['name']}' />"      
    end
    
    def list_form_text_field(column)
      
      if list_form_column_disabled?(column)
        
"{{active_#{resource_singular}.#{column['name']}}}"

      else
        
"<input #{list_form_common_field_attrs(column,[:disabled])} />"

      end
      
    end
    
    def list_form_column_disabled(column)      
      list_form_column_disabled?(column) ? "disabled='disabled'" : ""      
    end              
    
    def list_form_column_disabled?(column)                
      ! list_form_columns.include?(column['name'])
    end
    
    def list_form_common_field_attrs(column, excluded=[])     
      attrs = []
      attrs.push "ng-model='active_#{resource_singular}.#{column['name']}'"
      attrs.push "#{list_form_column_disabled(column)}" if ! excluded.include?(:disabled)
      attrs.push "error-message='#{resource_singular}_errors.#{column['name']}'"  if ! excluded.include?(:error)
      attrs.join(' ')
    end
    
    def list_has_position_indicator_column?
      list_columns.any? {|column| column['value_type'] == 'position_indicator' }
    end
    
  end
  
end  