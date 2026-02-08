class AddMapLinkToAttractions < ActiveRecord::Migration[7.1]
  def change
    add_column :attractions, :map_link, :string
  end
end
