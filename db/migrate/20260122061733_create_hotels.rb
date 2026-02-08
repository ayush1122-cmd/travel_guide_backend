class CreateHotels < ActiveRecord::Migration[7.1]
  def change
    create_table :hotels do |t|
      t.string :name
      t.string :image
      t.string :price_per_night
      t.float :rating
      t.string :address
      t.references :place, null: false, foreign_key: true

      t.timestamps
    end
  end
end
