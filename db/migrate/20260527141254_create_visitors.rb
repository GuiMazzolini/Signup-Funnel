class CreateVisitors < ActiveRecord::Migration[7.2]
  def change
    create_table :visitors do |t|
      t.string :visitor_token, null: false
      t.string :cta_variant, null: false

      t.timestamps
    end

    add_index :visitors, :visitor_token, unique: true
    add_index :visitors, :cta_variant
  end
end
