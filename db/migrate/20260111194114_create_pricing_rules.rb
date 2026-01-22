class CreatePricingRules < ActiveRecord::Migration[8.1]
  def change
    create_table :pricing_rules do |t|
      t.integer :days_before
      t.decimal :price_base

      t.timestamps
    end
  end
end
