class CreateCloudConfigs < ActiveRecord::Migration[8.0]
  def change
    create_table :cloud_configs do |t|
      t.string :name
      t.text :config

      t.timestamps
    end
  end
end
