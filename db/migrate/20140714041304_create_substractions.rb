class CreateSubstractions < ActiveRecord::Migration
  def change
    create_table :substractions do |t|
      t.integer :user_id
      t.integer :substracted_points
      t.string :reason
      t.datetime :created_at      
    end
  end
end
