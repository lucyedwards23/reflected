class CreateIePgoals < ActiveRecord::Migration[8.0]
  def change
    create_table :ie_pgoals do |t|
      t.string :name

      t.timestamps
    end
  end
end
