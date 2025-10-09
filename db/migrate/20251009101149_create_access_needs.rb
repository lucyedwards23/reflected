class CreateAccessNeeds < ActiveRecord::Migration[8.0]
  def change
    create_table :access_needs do |t|
      t.string :name

      t.timestamps
    end
  end
end
