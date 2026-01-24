class CreatePostInsights < ActiveRecord::Migration[8.1]
  def change
    create_table :post_insights do |t|
      t.references :post, null: false, foreign_key: true
      t.integer :word_count
      t.integer :read_time
      t.string :length
      t.text :summary

      t.timestamps
    end
  end
end
