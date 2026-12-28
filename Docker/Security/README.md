# Security / Operations Docker Stack

Reverse proxy (Traefik), automatic image updates (Watchtower), and a management UI (Portainer).

## Services

| Service | Access | Notes |
| :-- | :-- | :-- |
| Traefik v3 | Ports 80/443 | HTTP is redirected to HTTPS. Dashboard at `https://$TRAEFIK_DASHBOARD_HOST` behind basic auth |
| Socket proxy | Internal only | Read-only Docker API for Traefik |
| Watchtower | None | Maintained fork (`nickfedor/watchtower`); updates daily at 04:00 by default |
| Portainer CE | `https://<host>:9443` | Self-signed certificate by default |

## Usage

```bash
cp .env.example .env
htpasswd -nB admin   # paste the output into TRAEFIK_DASHBOARD_AUTH (keep the single quotes)
nano .env
docker compose up -d
```

Point a DNS record for `TRAEFIK_DASHBOARD_HOST` at this host before starting so Let's Encrypt can issue a certificate.

## Routing Other Services

Attach the service to the shared `proxy` network and opt in with labels:

```yaml
services:
  sonarr:
    networks:
      - proxy
    labels:
      - "traefik.enable=true"
      - "traefik.http.routers.sonarr.rule=Host(`sonarr.example.com`)"
      - "traefik.http.routers.sonarr.entrypoints=websecure"
      - "traefik.http.routers.sonarr.tls.certresolver=letsencrypt"
      - "traefik.http.routers.sonarr.middlewares=security-headers@file"

networks:
  proxy:
    external: true
```

## Security Notes

- Traefik reads Docker through `socket-proxy`, which only allows read access to containers and networks.
- Watchtower and Portainer still mount the Docker socket with write access because they create and recreate containers. Anyone who controls either container controls the host.
- Set `WATCHTOWER_LABEL_ENABLE=true` to update only containers labelled `com.centurylinklabs.watchtower.enable=true`. Avoid auto-updating databases.
