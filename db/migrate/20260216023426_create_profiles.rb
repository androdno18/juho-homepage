class CreateProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :profiles do |t|
      t.string :name, null: false
      t.string :headline, null: false
      t.text :bio, null: false

      t.timestamps
    end
  end
end
