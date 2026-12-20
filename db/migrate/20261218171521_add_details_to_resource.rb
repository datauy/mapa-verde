class AddDetailsToResource < ActiveRecord::Migration[7.1]
  def change
    add_column :resources, :fcom, :boolean, default: false
    add_column :resources, :rtype, :integer
  end
end
