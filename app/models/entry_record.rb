class EntryRecord < ApplicationRecord
  belongs_to :user
  belongs_to :access_need, class_name: 'AccessNeed'
  belongs_to :iep_goal, class_name: "IePgoal"
  belongs_to :education_level
end
