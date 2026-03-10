class CreateWords < ActiveRecord::Migration[8.0]
  def change
    create_table :words do |t|
      t.string :content,     null: false
      t.string :translation, null: false
      t.string :difficulty,  null: false, default: "easy"

      t.timestamps
    end
    add_index :words, :difficulty
  end
end
