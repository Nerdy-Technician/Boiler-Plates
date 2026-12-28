# Changelog

All notable changes to this project will be documented in this file.

The format is loosely based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/) and versions follow the automated release workflow rules.

## [Unreleased]
- Security stack: Traefik now reads Docker through a read-only socket proxy, only routes opted-in containers, redirects HTTP to HTTPS, and serves its dashboard over TLS behind basic auth (port 8080 no longer published).
- Security stack: replaced archived `containrrr/watchtower` with the maintained `nickfedor/watchtower` fork on a daily schedule; Portainer now uses its `lts` tag and HTTPS port 9443.
- Nextcloud, OnlyOffice and Draw.io now use `.env.example` files instead of inline secrets; Nextcloud no longer publishes its database port and waits for healthy MariaDB/Redis.
- Database stack ports bind to `127.0.0.1` by default (`BIND_ADDRESS`), with healthchecks and restart policies.
- Pinned major versions for stateful images (Postgres 17, MariaDB 11.8, MySQL 8.4, MongoDB 8, Redis 8, InfluxDB 1.11, TimescaleDB pg17, Nextcloud 35, Traefik v3, Uptime Kuma 2, Node 24). Radarr now defaults to `latest` instead of `nightly`.
- Removed the obsolete `version:` key from all Compose files and normalised indentation.
- Fixed *arr healthchecks to use the unauthenticated `/ping` endpoint, fixed swapped PUID/PGID comments, and renamed PodGrab's compose file to `docker-compose.yml`.
- Added sample `prometheus.yml` and `nginx.conf`, Grafana admin credentials, and restart policies for Monitoring and Web.
- `make validate` now fails on Compose warnings, untagged images, `version:` keys and inline secret placeholders; added `yamllint` (`make lint`) to CI and raised ShellCheck to warning level.
- README: linked table of contents, fixed OnlyOffice port, license badge and section numbering.
- Fixed Lidarr Docker image casing and README port examples.
- Fixed Transmission healthcheck to target the Transmission web UI.
- Standardized Docker environment templates on `.env.example`.
- Added a root `.gitignore` for local env files and runtime data.
- Aligned release automation with `v`-prefixed semantic tags.
- Added repository validation tooling, Makefile commands, and CI checks.
- Added stack catalog and contribution guidelines.
- Added Docker template guide and editor defaults.
- Removed checked-in OS thumbnail files.
- Added Uptime Kuma, Vaultwarden, Paperless-ngx, and Borgmatic boilerplates.

## [0.1.0] - Initial automated release
- Initial directory structure
- Added Media and Selfhosted docker-compose examples
- Added NGINX, Apache, and Systemd boilerplates
- Added auto-release workflow
