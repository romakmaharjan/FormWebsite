class CreateSubmissions < ActiveRecord::Migration[7.2]
  def change
    create_table :submissions do |t|
      t.string :name
      t.text :address
      t.string :contact_no

      t.timestamps
    end
  end
end
