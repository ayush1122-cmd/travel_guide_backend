class AddMapLinkToPlaces < ActiveRecord::Migration[7.1]
  def change
    add_column :places, :map_link, :string
  end
end
