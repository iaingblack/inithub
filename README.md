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
