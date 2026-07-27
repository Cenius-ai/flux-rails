# frozen_string_literal: true

class CreatePodcasts < ActiveRecord::Migration[7.2]
  def change
    create_table :podcasts do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :image_url, null: false
      t.string :website, null: false

      t.timestamps
    end

    add_index :podcasts, :title
  end
end
