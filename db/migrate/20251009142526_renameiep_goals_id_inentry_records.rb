class RenameiepGoalsIdInentryRecords < ActiveRecord::Migration[8.0]
  def change
    rename_column :entry_records, :ie_pgoals_id, :iep_goal_id
  end
end
