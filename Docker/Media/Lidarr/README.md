<p align="center"> <img src="/Images/Media/Lidarr.png" alt="Lidarr Icon" style="width: 25%;"></p>


# Lidarr 🎵

Lidarr is a music collection management tool for Usenet and BitTorrent users. It allows you to automatically download and organize music files, making it easy to enjoy your favorite music with accurate metadata.

## 🌟 Features

- **Automatic Music Downloads**: Lidarr can monitor your music library and automatically download new music releases.
- **Music Collection Management**: You can easily search for and manage your music collection, including album artwork, artist information, and track details.
- **Music Customization**: Lidarr allows you to customize music settings, such as preferred music quality, file formats, and metadata sources.
- **Integration with Media Servers**: Lidarr integrates with popular media servers like Plex, Emby, and Jellyfin to ensure that your music is available for streaming.
- **Notifications**: Lidarr can send notifications when new music releases are downloaded or when there are issues with music downloads.

## 🚀 Getting Started

To get started with Lidarr, you can follow the installation instructions in the [official Lidarr documentation](https://lidarr.audio/#downloads). Once installed, you can access the Lidarr web interface by opening your browser and navigating to `http://localhost:8686`.

## 📚 Documentation

For more information on how to use Lidarr and its advanced features, you can refer to the [official Lidarr documentation](https://github.com/lidarr/Lidarr/wiki)

## 🐳 Docker Install

This folder includes a [Docker Compose template](docker-compose.yml) with permissions and a healthcheck.

```bash
sudo mkdir -p /srv/Media/Lidarr
cd /srv/Media/Lidarr
wget https://raw.githubusercontent.com/Nerdy-Technician/Boiler-Plates/main/Docker/Media/Lidarr/docker-compose.yml
nano docker-compose.yml
```

The template looks like this:

```yaml
services:
  lidarr:
    image: lscr.io/linuxserver/lidarr:latest
    container_name: Lidarr_Music
    hostname: Lidarr_Music
    restart: unless-stopped
    environment:
      - TZ=Europe/London # Your time zone
      - PUID=1000 # Host user ID that owns the media (run `id -u`)
      - PGID=1000 # Host group ID that owns the media (run `id -g`)
    ports:
      - "8686:8686" # Change the left side to use a different host port
    volumes:
      - ./config:/config # App config
      - /Videos/Music:/Music # Music library
      - /Downloads:/downloads # Download client folder
      - /Archive/Backup:/backup # Backup / archive folder
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:8686/ping"]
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
sudo ufw allow 8686/tcp
```

## 🤝 Contributing

If you would like to contribute to Lidarr, please check out the [contribution guidelines](https://github.com/lidarr/Lidarr/blob/develop/.github/CONTRIBUTING.md).

## 📃 License

Lidarr is released under the [GPLv3 license](https://github.com/lidarr/Lidarr/blob/develop/LICENSE.md).
