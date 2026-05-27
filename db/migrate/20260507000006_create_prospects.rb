class CreateProspects < ActiveRecord::Migration[8.0]
  def change
    create_table :prospects do |t|
      t.references :pipeline_stage, null: false, foreign_key: true
      t.references :scan_job,       null: true,  foreign_key: true
      t.string  :business_name,         null: false
      t.string  :category
      t.string  :address
      t.string  :city
      t.string  :phone
      t.string  :email
      t.string  :website_url
      t.string  :facebook_url
      t.string  :instagram_url
      t.string  :linkedin_url
      t.string  :google_maps_url
      t.string  :google_maps_place_id
      t.string  :source,                default: "google_maps"
      t.text    :notes
      t.decimal :rating,                precision: 3, scale: 1
      t.integer :review_count,          default: 0
      t.datetime :found_at
      t.timestamps
    end

    add_index :prospects, :google_maps_place_id, unique: true,
              where: "google_maps_place_id IS NOT NULL"
    add_index :prospects, :city
    add_index :prospects, :found_at
  end
end
