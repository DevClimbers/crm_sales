class CreatePipelineStages < ActiveRecord::Migration[8.0]
  def change
    create_table :pipeline_stages do |t|
      t.string  :name,     null: false
      t.integer :position, null: false
      t.string  :color,    null: false, default: "#6366f1"
      t.boolean :is_final, null: false, default: false
      t.timestamps
    end
    add_index :pipeline_stages, :position
  end
end
