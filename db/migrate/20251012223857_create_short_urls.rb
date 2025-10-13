class CreateShortUrls < ActiveRecord::Migration[8.0]
  def change
    create_table :short_urls do |t|
      t.string :original_url
      t.string :code
      t.integer :clicks
      t.references :user, null: false, foreign_key: true
      t.string :title

      t.timestamps
    end
    add_index :short_urls, :code
  end
end
