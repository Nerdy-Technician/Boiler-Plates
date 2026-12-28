# PodGrab 🎧

PodGrab is a versatile podcast downloader designed to simplify the process of managing and organizing your favorite podcasts. With PodGrab, you can automatically download new episodes of your subscribed podcasts, ensuring you never miss an update from your favorite shows.

## 🌟 Features

- **Podcast Subscription Management**: PodGrab allows you to subscribe to your favorite podcasts and automatically downloads new episodes as they become available.
- **Automatic Download**: Once subscribed, PodGrab automatically fetches new episodes, saving you time and effort.
- **Customizable Download Options**: You can customize download settings such as download schedule, download location, and episode retention policies to suit your preferences.
- **Episode Organization**: PodGrab helps you keep your podcast library organized by sorting episodes into folders based on podcast name, release date, or any other criteria you define.
- **Offline Listening**: Downloaded episodes are stored locally, allowing you to listen offline whenever and wherever you want.
- **Podcast Discovery**: Discover new podcasts based on your interests using PodGrab's built-in podcast directory or by importing podcast feeds.

## 🚀 Getting Started

To get started with PodGrab, you can follow the installation instructions below. Once installed, you can access the PodGrab interface by opening your browser and navigating to `http://localhost:8787`.

## 🐳 Docker Install

This folder includes a [Docker Compose template](docker-compose.yml):

```bash
sudo mkdir -p /srv/Media/PodGrab
cd /srv/Media/PodGrab
wget https://raw.githubusercontent.com/Nerdy-Technician/Boiler-Plates/main/Docker/Media/PodGrab/docker-compose.yml
nano docker-compose.yml
```

The template looks like this:

```yaml
services:
  podgrab:
    image: akhilrex/podgrab:latest
    container_name: Podcasts
    restart: unless-stopped
    environment:
      - CHECK_FREQUENCY=240
      # - PASSWORD=change-me # Uncomment to enable basic auth (username: podgrab)
      - PUID=1000 # Host user ID (run `id -u`)
      - PGID=1000 # Host group ID (run `id -g`)
    ports:
      - "8787:8080"
    volumes:
      - ./data:/config
      - ./Podcasts:/assets # Change the left side to your podcast folder
```

Adjust the values to match your system, then start the container:

```bash
sudo docker compose up -d
```

If you use UFW, allow the web UI port:

```bash
sudo ufw allow 8787/tcp
```
