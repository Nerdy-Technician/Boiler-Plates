# Docker Boilerplates

This directory contains reusable Compose templates grouped by use case.

## Layout

| Directory | Purpose |
| :-- | :-- |
| `Backup/` | Backup and restore automation |
| `Dashboards/` | Dashboard and homepage services |
| `Database/` | Database and database-admin services |
| `Media/` | Media automation and playback stacks |
| `Monitoring/` | Metrics, dashboards, and observability |
| `Security/` | Reverse proxy, updates, and container management |
| `Selfhosted-365/` | Office and collaboration services |
| `Web/` | Generic web app and reverse proxy starters |

## Standard Workflow

```bash
cd Docker/<stack>
cp .env.example .env
nano .env
docker compose up -d
```

Some examples use external Docker networks. Create those before starting the stack:

```bash
docker network create Media
docker network create Office
```

Run repository checks from the project root:

```bash
make validate
```

## Conventions

- Keep real secrets out of committed files; every stack reads them from `.env`.
- Do not add a top-level `version:` key. Compose ignores it and `make validate` rejects it.
- Make image tags overridable: `image: postgres:${POSTGRES_TAG:-17}`.
- Pin a major version for anything with on-disk state or breaking upgrades (databases, Nextcloud, Traefik, Uptime Kuma). Stateless UIs and LinuxServer.io images may default to `latest`.
- Bind database and admin ports to `127.0.0.1` unless remote access is the point of the template.
- Add healthchecks where practical, and use `depends_on: condition: service_healthy` for databases.
- Use `restart: unless-stopped` for long-running services.
- Only mount the Docker socket when a service must manage containers, and mount it `:ro` when it only reads.
- Document external networks and required host paths.
- Name compose files `docker-compose.yml`.

## Featured Templates

| Template | Path | Default port |
| :-- | :-- | :-- |
| Borgmatic | `Backup/Borgmatic/` | None |
| Uptime Kuma | `Monitoring/Uptime-Kuma/` | `3001` |
| Vaultwarden | `Security/Vaultwarden/` | `8088` |
| Paperless-ngx | `Selfhosted-365/Paperless-ngx/` | `8010` |
