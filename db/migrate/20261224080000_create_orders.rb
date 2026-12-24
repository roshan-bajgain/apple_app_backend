class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :admin, :boolean, null: false, default: false

    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end

    # The name and price are copied from the menu item, so that an order still
    # shows what was bought after the item is edited or deleted.
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true
      t.references :menu_item, foreign_key: { on_delete: :nullify }
      t.string :name, null: false
      t.decimal :price, null: false
      t.integer :quantity, null: false
      t.timestamps
    end
  end
end
