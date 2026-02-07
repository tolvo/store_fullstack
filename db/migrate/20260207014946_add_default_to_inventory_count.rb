class AddDefaultToInventoryCount < ActiveRecord::Migration[8.1]
  def change
    change_column :products, :inventory_count, :integer, default: 0
  end
end
