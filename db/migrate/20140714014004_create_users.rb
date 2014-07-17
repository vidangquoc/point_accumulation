class CreateUsers < ActiveRecord::Migration
  def change
    create_table :users do |t|
      t.string :full_name
      t.string :card_code
      t.string :account_id
      t.integer :total_points, default: 0
      t.float   :total_money, default: 0
      t.integer :card_type_id
      t.datetime :created_at
    end
  end
end
