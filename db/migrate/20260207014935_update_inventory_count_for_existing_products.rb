class UpdateInventoryCountForExistingProducts < ActiveRecord::Migration[8.1]
  def change
    Product.where(inventory_count: nil).update_all(inventory_count: 0)
  end
end
