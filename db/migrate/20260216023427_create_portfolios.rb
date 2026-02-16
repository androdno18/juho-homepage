class CreatePortfolios < ActiveRecord::Migration[8.0]
  def change
    create_table :portfolios do |t|
      t.string :period, null: false
      t.string :title, null: false
      t.text :main_content, null: false
      t.string :tech_stack, null: false
      t.text :notes
      t.string :share_url

      t.timestamps
    end
  end
end
