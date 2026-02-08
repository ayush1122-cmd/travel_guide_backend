class CreatePlaces < ActiveRecord::Migration[7.1]
  def change
    create_table :places do |t|
      t.string :name
      t.text :description
      t.string :image

      t.timestamps
    end
  end
end
