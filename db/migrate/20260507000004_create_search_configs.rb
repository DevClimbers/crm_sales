class CreateSearchConfigs < ActiveRecord::Migration[8.0]
  def change
    create_table :search_configs do |t|
      t.string  :city,                       null: false, default: "Ciudad de México"
      t.string  :country,                    null: false, default: "MX"
      t.integer :radius_km,                  null: false, default: 25
      t.string  :categories,                 array: true, default: []
      t.boolean :auto_scan_enabled,          null: false, default: false
      t.integer :auto_scan_interval_hours,   null: false, default: 24
      t.integer :max_prospects_per_scan,     null: false, default: 100
      t.timestamps
    end
  end
end
