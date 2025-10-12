json.extract! cloud_config, :id, :name, :config, :created_at, :updated_at
json.url cloud_config_url(cloud_config, format: :json)
