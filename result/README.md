# Final project database

Local PostgreSQL 18 in Docker. Init scripts in `sql/init/` run in name order the first time
the data volume is created.

## Start

```sh
cd result
cp .env.example .env      # optional, to change credentials or port
docker compose up -d
docker compose ps         # wait for "healthy"
```

Connection (defaults): `postgresql://student:final-project-password@127.0.0.1:5433/final_project`

```sh
docker compose exec db psql -U student -d final_project
```

## Re-run init scripts

Init scripts only run on an empty volume. To rebuild from scratch:

```sh
docker compose down -v && docker compose up -d
```

## Run another SQL file

Everything in `sql/` is mounted read-only at `/project/sql`:

```sh
docker compose exec db psql -U student -d final_project -f /project/sql/queries.sql
```
