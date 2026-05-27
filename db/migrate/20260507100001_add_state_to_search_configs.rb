class AddStateToSearchConfigs < ActiveRecord::Migration[8.0]
  def change
    add_column :search_configs, :state, :string, default: ""
  end
end
