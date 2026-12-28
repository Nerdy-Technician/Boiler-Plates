<p align="center"> <img src="/Images/Media/Sonarr.png" alt="Sonarr Icon"></p>


# Sonarr 📺

Sonarr is a PVR (Personal Video Recorder) for Usenet and BitTorrent users. It allows you to automatically download and organize your favorite TV shows, making it easy to keep up with your favorite series.

## 🌟 Features

- **Automatic Episode Downloads**: Sonarr can monitor your favorite TV shows and automatically download new episodes as they become available.
- **Quality Management**: You can set preferred quality profiles to ensure that you always get the best version of your TV shows.
- **Series Management**: Sonarr keeps track of your TV show library, allowing you to easily browse and search for episodes.
- **Calendar View**: The built-in calendar view helps you keep track of upcoming episodes and season premieres.
- **Notifications**: Sonarr can send notifications when new episodes are downloaded or when there are issues with your downloads.

## 🚀 Getting Started

To get started with Sonarr, you can follow the installation instructions in the [official Sonarr documentation](https://sonarr.tv/#downloads). Once installed, you can access the Sonarr web interface by opening your browser and navigating to `http://localhost:8989`.

## 📚 Documentation

For more information on how to use Sonarr and its advanced features, you can refer to the [official Sonarr documentation](https://github.com/Sonarr/Sonarr/wiki)

## 🐳 Docker Install

This folder includes a [Docker Compose template](docker-compose.yml) with permissions and a healthcheck.

```bash
sudo mkdir -p /srv/Media/Sonarr
cd /srv/Media/Sonarr
wget https://raw.githubusercontent.com/Nerdy-Technician/Boiler-Plates/main/Docker/Media/Sonarr/docker-compose.yml
nano docker-compose.yml
```

The template looks like this:

```yaml
services:
  sonarr:
    image: lscr.io/linuxserver/sonarr:latest
    container_name: Sonarr_TV
    hostname: Sonarr_TV
    restart: unless-stopped
    environment:
      - TZ=Europe/London # Your time zone
      - PUID=1000 # Host user ID that owns the media (run `id -u`)
      - PGID=1000 # Host group ID that owns the media (run `id -g`)
    ports:
      - "8989:8989" # Change the left side to use a different host port
    volumes:
      - ./config:/config # App config
      - /Videos/TV-Shows:/tv # TV library
      - /Downloads:/downloads # Download client folder
      - /Archive/Backup:/backup # Backup / archive folder
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:8989/ping"]
      interval: 30s
      timeout: 10s
      retries: 5
```

Find the user and group IDs that own your media with:

```bash
id username
```

After adjusting the paths and IDs, start the container in the background:

```bash
sudo docker compose up -d
```

If you use UFW, allow the web UI port:

```bash
sudo ufw allow 8989/tcp
```

## 🤝 Contributing

If you would like to contribute to Sonarr,[Donate Here!](https://sonarr.tv/donate).

## 📃 License

Sonarr is released under the [GPLv3 license](https://github.com/Sonarr/Sonarr/blob/develop/LICENSE.md).