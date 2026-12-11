# SQL practice: rides per day

Needs Docker Desktop (with Compose) and Git. No Python is needed today.

```bash
docker compose up -d --wait          # PostgreSQL 16 on localhost:5432, table and fixture rows loaded
docker compose exec db psql -U de -d bikes
```

Run a query file from your shell:

```bash
docker compose exec db psql -U de -d bikes -f /sql/daily_rides.sql
```

The `sql/` folder is mounted into the container, so edits on your laptop are used at once.
Start again from fresh data: `docker compose down -v`, then `docker compose up -d --wait`.
