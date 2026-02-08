class AddMapLinkToHotels < ActiveRecord::Migration[7.1]
  def change
    add_column :hotels, :map_link, :string
  end
end
