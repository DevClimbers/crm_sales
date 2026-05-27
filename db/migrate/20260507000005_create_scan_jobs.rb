class CreateScanJobs < ActiveRecord::Migration[8.0]
  def change
    create_table :scan_jobs do |t|
      t.references :search_config, null: false, foreign_key: true
      t.string   :trigger,         null: false, default: "manual"
      t.string   :status,          null: false, default: "pending"
      t.integer  :prospects_found, default: 0
      t.integer  :prospects_new,   default: 0
      t.text     :error_message
      t.datetime :started_at
      t.datetime :finished_at
      t.timestamps
    end
    add_index :scan_jobs, :status
  end
end
