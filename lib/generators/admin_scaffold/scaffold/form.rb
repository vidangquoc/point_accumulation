module AdminScaffold
  
  module Form
    
    private
    
    def ignore_new_form?
      ( definitions[resource_singular]['form'].nil? ) ||
      (
        ! definitions[resource_singular]['form'].nil? &&
        ! definitions[resource_singular]['form']['customize'].nil? &&
        ! definitions[resource_singular]['form']['customize']['new'].nil? &&
        ! definitions[resource_singular]['form']['customize']['new']
      )
    end
    
    def generate_new_form?
      ! ignore_new_form?
    end
    
    def ignore_edit_form?
      ( definitions[resource_singular]['form'].nil? ) ||
      (
        ! definitions[resource_singular]['form'].nil? &&
        ! definitions[resource_singular]['form']['customize'].nil? &&
        ! definitions[resource_singular]['form']['customize']['edit'].nil? &&
        ! definitions[resource_singular]['form']['customize']['edit']
      )
    end
    
    def generate_edit_form?
      ! ignore_edit_form?
    end
    
    def generate_either_form?
      generate_new_form? || generate_edit_form?
    end
    
    def form_columns
      
      customizations = definitions[resource_singular]['form']['columns']['customize'] rescue nil
      
      columns = definitions[resource_singular]['form']['columns']['order'].delete(' ').split(',') rescue []
      
      columns.map do |column|
        {
          
          'name' => column,
          'readonly' => false,
          'disabled' => false,
          'field_type' => 'text'
          
        }.merge( (customizations.nil? || customizations[column].nil?) ? {} : customizations[column] )
      end
      
    end
    
    def postable_form_columns
      
      form_columns.select { |column| !column['disabled'] }.map{ |column| column['name'] }
      
    end
    
    def form_foreign_key_columns
      form_columns.select { |column| foreign_key?(column['name']) }
    end
    
    def form_value_group_columns
      form_columns.select { |column| column['field_type'] == 'value_group' }
    end
    
    def init_form_associates
      [int_form_associate_columns, init_form_value_group_columns].join("\n")
    end
    
    def int_form_associate_columns
      
      form_foreign_key_columns.map do |column|       
      
        column_name  = column['name']
        presentation = column['presentation'].blank? ? 'id' :column['presentation']
        
        to_json_hash = assoc_db_column?(column_name, presentation) ? ":only => [:id, :#{presentation}]" : ":only => [:id], :methods=> [:#{presentation}]"
        
        "<input type='hidden' ng-init='#{assoc_model(column_name).pluralize}=<%= #{assoc_classname(column_name)}.all.to_json(#{to_json_hash}) %>' />"
        
      end.join("\n")
      
    end
    
    def init_form_value_group_columns 
      form_value_group_columns.map { |column| "<input type='hidden' ng-init='#{column['name'].pluralize}=<%= #{column['value_group_expression']}.to_json %>' />"}.join("\n")                
    end
    
    def form_select_field(column)
      
      column_name = column['name']
      presentation = column['presentation'].blank? ? 'id' :column['presentation']
       
"<select name='#{ column_name }' ng-model='#{ resource_singular }.#{ column_name }' reset-server-error #{ readonly_attr(column) } #{ disabled_attr(column) } >
  <option value='' ng-selected='!#{ resource_singular }.#{ column_name }'> -- select -- </option>
  <option ng-repeat='#{ assoc_model(column_name) } in #{ assoc_model(column_name).pluralize } | orderBy:\"#{presentation }\"'
    value='{{#{ assoc_model(column_name) }.id}}'
    ng-selected='#{ assoc_model(column_name) }.id==#{ resource_singular }.#{ column_name }' >{{#{ assoc_model(column_name) }.#{ presentation }}}
  </option>
</select>"
      
    end
    
    def form_value_group_field(column)

"<select name='#{ column['name'] }' ng-model='#{ resource_singular }.#{ column['name'] }' reset-server-error #{ readonly_attr(column) } #{ disabled_attr(column) } >
  <option value='' ng-selected='!#{ resource_singular }.#{ column['name'] }'> -- select -- </option>
  <option ng-repeat='(key, value) in #{column['name'].pluralize}'
          value='{{key}}'
          ng-selected='key==#{ resource_singular }.#{ column['name'] }' >{{value}}
  </option>
</select>"      
      
    end
    
    def field_label(column)
      ( foreign_key?(column['name']) ? belongs_to_association_name(column['name']) : column['name'] ).titleize
    end
    
    def common_attrs(column)
      "name='#{column['name']}' ng-model='#{resource_singular}.#{column['name']}' reset-server-error #{ readonly_attr(column) } #{ disabled_attr(column)} "
    end
    
    def readonly_attr(column)
      column['readonly'] ? "readonly='readonly'" : ""
    end
    
    def disabled_attr(column)
      column['disabled'] ? "disabled='disabled' ng-show='#{resource_singular}.id'" : ""
    end
    
    def required_mark(column)
      required_column?(column['name']) ? "<span class='required'>*</span>" : ""
    end
    
    def show_field?(column)
      column['disabled'] ? "ng-show='#{resource_singular}.id'" : ""
    end
     
  end
  
end
