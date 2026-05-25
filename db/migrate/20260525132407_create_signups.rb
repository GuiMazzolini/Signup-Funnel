class CreateSignups < ActiveRecord::Migration[7.2]
  def change
    create_table :signups do |t|
      t.string :email, null: false
      t.string :name, null: false
      t.string :interest, null: false
      t.string :cta_variant, null: false, default: "control"

      t.timestamps
    end

    add_index :signups, :email
  end
end
