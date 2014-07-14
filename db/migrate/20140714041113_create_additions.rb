class CreateAdditions < ActiveRecord::Migration
  def change
    create_table :additions do |t|
      t.integer :user_id
      t.float :money_amount
      t.float :card_factor
      t.integer :added_points
      t.datetime :created_at
    end
  end
end
