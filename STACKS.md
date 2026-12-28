# Stack Catalog

Use this as the quick decision guide for the templates in this repository.

## Docker Stacks

Every stack ships a `.env.example`. Copy it to `.env` before starting.

| Stack | Path | Best for | Network | Default port(s) |
| :-- | :-- | :-- | :-- | :-- |
| MediaBox | `Docker/Media/` | Plex and media automation | External `Media` | Per service, see `.env.example` |
| Borgmatic | `Docker/Backup/Borgmatic/` | Scheduled encrypted backups | None | None |
| Homarr | `Docker/Dashboards/Homarr/` | Server dashboard | External, configurable | `7575` |
| Database | `Docker/Database/` | Local database lab | Internal bridge | Bound to `127.0.0.1` |
| Monitoring | `Docker/Monitoring/` | Prometheus and Grafana starter | Internal bridge | `9090`, `3000` |
| Uptime Kuma | `Docker/Monitoring/Uptime-Kuma/` | Uptime checks and status pages | Internal bridge | `3001` |
| Security | `Docker/Security/` | Traefik, Watchtower, Portainer | `proxy` (shared) | `80`, `443`, `9443` |
| Vaultwarden | `Docker/Security/Vaultwarden/` | Password manager | Internal bridge | `8088` |
| Web | `Docker/Web/` | NGINX plus Node app starter | Internal bridge | `8080` |
| Nextcloud | `Docker/Selfhosted-365/Nextcloud/` | File sync and collaboration | External `Office` | `8080` |
| OnlyOffice | `Docker/Selfhosted-365/OnlyOffice/` | Document editing for Nextcloud | External `Office` | `8081` |
| Draw.io | `Docker/Selfhosted-365/Draw.io/` | Diagramming | External `Office` | `8082` |
| Paperless-ngx | `Docker/Selfhosted-365/Paperless-ngx/` | Document management and OCR | Internal bridge | `8010` |

## Single-Service Media Templates

| Service | Path | Default port |
| :-- | :-- | :-- |
| Bazarr | `Docker/Media/Bazarr/` | `6767` |
| Lidarr | `Docker/Media/Lidarr/` | `8686` |
| PodGrab | `Docker/Media/PodGrab/` | `8787` |
| Prowlarr | `Docker/Media/Prowlarr/` | `9696` |
| Radarr | `Docker/Media/Radarr/` | `7878` |
| Sonarr | `Docker/Media/Sonarr/` | `8989` |
| Transmission | `Docker/Media/Transmission/` | `9091` |

## Host Configs

| Area | Path | Includes |
| :-- | :-- | :-- |
| NGINX | `Configs/NGINX/` | Single-site, multi-site, security headers |
| Apache | `Configs/Apache/` | VirtualHost examples and security headers |
| Fail2Ban | `Security/Fail2Ban/` | SSH, NGINX auth, Transmission filters |
| UFW | `Security/UFW.md` | Baseline firewall commands |
| Systemd | `Systemd/` | Generic app and Docker Compose units |

## Recommended Flow

1. Pick a stack from the catalog.
2. Copy `.env.example` to `.env`.
3. Replace placeholder paths, domains, ports, and secrets.
4. Create any required external network.
5. Run `make validate`.
6. Start the stack with `docker compose up -d` or `docker-compose up -d`.
