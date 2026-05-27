class CreateWebAudits < ActiveRecord::Migration[8.0]
  def change
    create_table :web_audits do |t|
      t.references :prospect, null: false, foreign_key: true, index: false
      t.boolean :has_ssl
      t.boolean :is_mobile_friendly
      t.decimal :load_time_seconds,    precision: 6, scale: 3
      t.integer :performance_score
      t.integer :seo_score
      t.integer :accessibility_score
      t.boolean :has_meta_title
      t.boolean :has_meta_description
      t.boolean :has_h1
      t.integer :h1_count
      t.jsonb   :issues,               default: {}
      t.jsonb   :ai_analysis,          default: {}
      t.jsonb   :raw_pagespeed_data,   default: {}
      t.datetime :audited_at
      t.timestamps
    end

    add_index :web_audits, :prospect_id, unique: true
    add_index :web_audits, :seo_score
  end
end
