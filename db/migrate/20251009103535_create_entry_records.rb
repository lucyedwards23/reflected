class CreateEntryRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :entry_records do |t|
      t.text :intervention_helped
      t.text :intervention_not_helped
      t.boolean :is_public
      t.references :user, null: false, foreign_key: true
      t.references :access_needs, null: false, foreign_key: true
      t.references :ie_pgoals, null: false, foreign_key: true
      t.references :education_levels, null: false, foreign_key: true

      t.timestamps
    end
  end
end
