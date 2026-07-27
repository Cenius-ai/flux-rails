# frozen_string_literal: true

class CreateEpisodes < ActiveRecord::Migration[7.2]
  def change
    create_table :episodes do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :audio_url, null: false
      t.datetime :published_at, null: false
      t.references :podcast, null: false, foreign_key: true

      t.timestamps
    end

    add_index :episodes, :published_at
    add_index :episodes, :title
  end
end
