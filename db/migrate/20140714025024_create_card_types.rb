class CreateCardTypes < ActiveRecord::Migration
  def change
    create_table :card_types do |t|
      t.string :card_type_key
      t.string :name     
      t.float :factor
    end
  end
end
