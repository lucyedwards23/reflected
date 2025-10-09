class RenameeducationLevelsIdInentryRecords < ActiveRecord::Migration[8.0]
  def change
    rename_column :entry_records, :education_levels_id, :education_level_id
  end
end
