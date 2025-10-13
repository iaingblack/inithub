# README

## Setup

To setup do this.

Start a server

```bash
rails server
```

```bash
rails generate scaffold CloudConfig name:string config:text
bin/rails db:migrate
```

To see DB, run something invoke

```bash
sqlite3 storage/development.sqlite3
.schema
.tables
select * from cloud_configs
```

Go to: [http://localhost:3000/cloud_configs]

To see routes do this

```bash
bin/rails routes
```

To see the rails console and interact with things, do this (assuming app/controllers/cloud_configs_controller)

```bash
bin/rails console
CloudConfig.all
```

Then, we an see how the view actually displays this in the app/views/cloud_configs/index.html.erb

The basic way it all works is this;

User Request -> Route -> Controller Action -> Fetches Data (Model) -> Render View

## Kamal

Edit config/deploy.yaml

Setup a dockerhub token and run something like this

```bash
export KAMAL_REGISTRY_PASSWORD=sdmasdlkalsdmsad
kamal setup
```

Then to manage it you can do these

```bash
# Stop
kamal app stop
# Start
kamal app start
# Reboot
kama app boot
# Other Options
kamal app help
```
