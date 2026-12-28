<p align="center"> <img src="/Images/Media/Bazarr.png" alt="Bazarr Icon"></p>


# Bazarr 🎥

Bazarr is a subtitle management tool for Usenet and BitTorrent users. It allows you to automatically download and organize subtitles for your favorite movies and TV shows, making it easy to enjoy your media with accurate subtitles.

## 🌟 Features

- **Automatic Subtitle Downloads**: Bazarr can monitor your movie and TV show library and automatically download subtitles in your preferred languages.
- **Subtitle Management**: You can easily search for and manage subtitles for your media collection.
- **Subtitle Customization**: Bazarr allows you to customize subtitle settings, such as preferred languages, providers, and quality.
- **Integration with Media Servers**: Bazarr integrates with popular media servers like Plex, Emby, and Jellyfin to ensure that subtitles are available for your media.
- **Notifications**: Bazarr can send notifications when new subtitles are downloaded or when there are issues with subtitle downloads.

## 🚀 Getting Started

To get started with Bazarr, you can follow the installation instructions in the [official Bazarr documentation](https://www.bazarr.media/#downloads). Once installed, you can access the Bazarr web interface by opening your browser and navigating to `http://localhost:6767`.

## 📚 Documentation

For more information on how to use Bazarr and its advanced features, you can refer to the [official Bazarr documentation](https://github.com/morpheus65535/bazarr/wiki)

## 🐳 Docker Install

This folder includes a [Docker Compose template](docker-compose.yml) with permissions and a healthcheck.

```bash
sudo mkdir -p /srv/Media/Bazarr
cd /srv/Media/Bazarr
wget https://raw.githubusercontent.com/Nerdy-Technician/Boiler-Plates/main/Docker/Media/Bazarr/docker-compose.yml
nano docker-compose.yml
```

The template looks like this:

```yaml
services:
  bazarr:
    image: lscr.io/linuxserver/bazarr:latest
    container_name: Bazarr_Subtitles
    hostname: Bazarr_Subtitles
    restart: unless-stopped
    environment:
      - TZ=Europe/London # Your time zone
      - PUID=1000 # Host user ID that owns the media (run `id -u`)
      - PGID=1000 # Host group ID that owns the media (run `id -g`)
    ports:
      - "6767:6767" # Change the left side to use a different host port
    volumes:
      - ./config:/config # App config
      - /Videos/Movies:/Movies # Films / movies library
      - /Videos/TV:/TV # TV library
      - /Archive/Backup:/backup # Backup / archive folder
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:6767/"]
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
sudo ufw allow 6767/tcp
```

## 🤝 Contributing

If you would like to contribute to Bazarr, please check out the [contribution guidelines](https://github.com/bazarr/bazarr/blob/develop/.github/CONTRIBUTING.md).

## 📃 License

Bazarr is released under the [GPLv3 license](https://github.com/bazarr/bazarr/blob/develop/LICENSE.md).
