class CreateAttractions < ActiveRecord::Migration[7.1]
  def change
    create_table :attractions do |t|
      t.string :name
      t.string :image
      t.string :distance
      t.text :how_to_reach
      t.references :place, null: false, foreign_key: true

      t.timestamps
    end
  end
end
