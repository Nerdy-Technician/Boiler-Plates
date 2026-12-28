
<p align="center"> <img src="Images/Header.png" alt="Header Images"></p>

# 🚀 Awesome Code and Configuration Boilerplates 🛠️

### Welcome! This repository provides elegant, well-structured boilerplate code and configuration examples to jumpstart self-hosted, containerized, and service-managed environments.

[![GPLv3 License](https://img.shields.io/badge/License-GPL%20v3-yellow.svg)](LICENSE)
[![Validate Templates](https://github.com/Nerdy-Technician/Boiler-Plates/actions/workflows/validate.yml/badge.svg)](https://github.com/Nerdy-Technician/Boiler-Plates/actions/workflows/validate.yml)

<p align="center">
  <a href="https://discord.gg/FhwKMgupxB"><img src="https://raw.githubusercontent.com/Nerdy-Technician/NerdyStore/main/.github/discord-button.svg" alt="Join the Discord" height="56"></a>
</p>

## Copy Projects Locally

Clone the project:

```bash
git clone https://github.com/Nerdy-Technician/Boiler-Plates.git
cd Boiler-Plates
```

## Quick Start

Most Docker stacks follow the same pattern:

```bash
cd Docker/Media
cp .env.example .env
nano .env
docker network create Media
docker compose up -d
```

Notes:
- Copy `.env.example` to `.env` before starting stacks that include one.
- Adjust paths, time zone, user IDs, passwords, and ports before exposing services.
- Some stacks use an external Docker network; create it first or change the network name in `.env`.
- Databases and admin UIs in the Database stack bind to `127.0.0.1` by default; set `BIND_ADDRESS` to expose them.
- For older hosts, `docker-compose up -d` may be used instead of `docker compose up -d`.
- Use the [Stack Catalog](STACKS.md) when deciding which template to start from.

## 📑 Table of Contents

1. [Media Stack](#1-media-stack)
2. [Selfhosted 365](#2-selfhosted-365)
3. [Additional Stacks](#3-additional-stacks)
4. [Config Boilerplates](#4-config-boilerplates)
5. [Security & Hardening](#5-security--hardening)
6. [Validate Templates](#6-validate-templates)
7. [Roadmap](#7-roadmap)
8. [Release Automation](#8-release-automation)
9. [Contributing](#9-contributing)
10. [License](#10-license)

The [Stack Catalog](STACKS.md) lists every template with its path, env file, network and default port.

## 1. Media Stack

| Program | Project URL | Docker Compose 🐳 | Standard Port |
| :--: | :--: | :--: | :--: |
| [Bazarr 🗚](Docker/Media/Bazarr/) | https://www.bazarr.media/ | ✅ | 6767/tcp |
| [Lidarr 🎵](Docker/Media/Lidarr/) | https://lidarr.audio/ | ✅ | 8686/tcp |
| [Prowlarr 🌐](Docker/Media/Prowlarr/) | https://prowlarr.com/ | ✅ | 9696/tcp |
| [Radarr 🎬](Docker/Media/Radarr/) | https://radarr.video/ | ✅ | 7878/tcp |
| [Sonarr 📺](Docker/Media/Sonarr/) | https://sonarr.tv/ | ✅ | 8989/tcp |
| [Transmission 🧲](Docker/Media/Transmission/) | https://transmissionbt.com/ | ✅ | 9091/tcp |
| [PodGrab 🎧](Docker/Media/PodGrab/) | https://github.com/akhilrex/podgrab | ✅ | 8787/tcp |

Install them all, plus Plex, Tautulli, Overseerr and more, with the MediaBox [Docker Compose template](Docker/Media/docker-compose.yml).

## 2. Selfhosted 365

| Program | Project URL | Docker Compose 🐳 | Standard Port |
| :--: | :--: | :--: | :--: |
| [Nextcloud](Docker/Selfhosted-365/Nextcloud/) | https://nextcloud.com/ | ✅ | 8080/tcp |
| [OnlyOffice](Docker/Selfhosted-365/OnlyOffice/) | https://www.onlyoffice.com/ | ✅ | 8081/tcp |
| [Draw.io](Docker/Selfhosted-365/Draw.io/) | https://app.diagrams.net/ | ✅ | 8082/tcp |
| [Paperless-ngx](Docker/Selfhosted-365/Paperless-ngx/) | https://docs.paperless-ngx.com/ | ✅ | 8010/tcp |

Nextcloud, OnlyOffice and Draw.io share the external `Office` network: `docker network create Office`.

## 3. Additional Stacks

| Category | Path | Notes |
| :-- | :-- | :-- |
| Backup | [`Docker/Backup/Borgmatic/`](Docker/Backup/Borgmatic/) | Scheduled Borg/Borgmatic backups |
| Database | [`Docker/Database/`](Docker/Database/) | Postgres, MariaDB, MySQL, MongoDB, Redis, InfluxDB, TimescaleDB + admin UIs |
| Dashboards | [`Docker/Dashboards/Homarr/`](Docker/Dashboards/Homarr/) | Homarr dashboard |
| Monitoring | [`Docker/Monitoring/`](Docker/Monitoring/) | Prometheus + Grafana starter |
| Uptime | [`Docker/Monitoring/Uptime-Kuma/`](Docker/Monitoring/Uptime-Kuma/) | Uptime checks and status pages |
| Passwords | [`Docker/Security/Vaultwarden/`](Docker/Security/Vaultwarden/) | Vaultwarden password manager |
| Web | [`Docker/Web/`](Docker/Web/) | NGINX in front of a Node app |

See the [Docker template guide](Docker/README.md) for conventions and workflow notes.

## 4. Config Boilerplates

| Type | Directory | Highlights |
| :-- | :-- | :-- |
| NGINX | [`Configs/NGINX/`](Configs/NGINX/) | Single-site, multi-site, security headers |
| Apache | [`Configs/Apache/`](Configs/Apache/) | VirtualHost examples + security |
| Systemd | [`Systemd/`](Systemd/) | Manage Docker Compose projects and generic apps |

## 5. Security & Hardening

| Component | Path | Purpose |
| :-- | :-- | :-- |
| Traefik | [`Docker/Security/`](Docker/Security/) | Reverse proxy, automatic TLS, authenticated dashboard |
| Watchtower | [`Docker/Security/`](Docker/Security/) | Scheduled image updates (maintained fork) |
| Portainer | [`Docker/Security/`](Docker/Security/) | Container management UI over HTTPS |
| Fail2Ban | [`Security/Fail2Ban/`](Security/Fail2Ban/) | Intrusion prevention (SSH, NGINX, Transmission) |
| UFW | [`Security/UFW.md`](Security/UFW.md) | Host firewall baseline rules |

Quick start (security stack):

```bash
cd Docker/Security
cp .env.example .env
nano .env
docker compose up -d
```

To route an app through Traefik, attach it to the `proxy` network and add labels (see the [stack README](Docker/Security/README.md)). Apply Fail2Ban filters, then restart the service.

## 6. Validate Templates

Run the full validation suite:

```bash
make validate
```

It checks YAML syntax, renders every Compose file (warnings count as failures), checks `.env.example` coverage, and enforces template conventions: no obsolete `version:` key, tagged images, and no inline secrets.

Lint YAML style (needs `yamllint`):

```bash
make lint
```

## 7. 🛤️ Roadmap

- Expand Docker Compose templates (full Monitoring stack with exporters)
- Add Kubernetes manifests
- Add systemd timer examples
- Provide SSL (Let's Encrypt) automation scripts

## 8. 🚀 Release Automation

Automatic releases are created on each push to `main` using `.github/workflows/auto-release.yml`.

Versioning rules (semantic-ish):
- Start at `v0.1.0` if no tag exists
- MAJOR bump for `BREAKING CHANGE` or `!` markers
- MINOR bump for any `feat:` commit
- PATCH bump otherwise

Each release contains commit subjects since the last tag. Manual trigger available via workflow dispatch.

## 9. 🤝 Contributing

1. Fork the repository
2. Create a branch: `git checkout -b feat/my-feature`
3. Commit using Conventional Commits (`feat:`, `fix:`, `docs:` etc.)
4. Run `make validate`
5. Push and open a Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for template guidelines.

## 10. License

GPLv3. See [LICENSE](LICENSE).
