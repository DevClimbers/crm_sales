class CreateActivities < ActiveRecord::Migration[8.0]
  def change
    create_table :activities do |t|
      t.references :prospect, null: false, foreign_key: true
      t.string   :activity_type, null: false
      t.text     :description,   null: false
      t.datetime :scheduled_at
      t.datetime :completed_at
      t.timestamps
    end

    add_index :activities, [ :prospect_id, :created_at ]
  end
end
