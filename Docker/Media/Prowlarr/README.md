<p align="center"> <img src="/Images/Media/Prowlarr.png" alt="Prowlarr Icon"></p>


# Prowlarr 📺

Prowlarr is an indexer specifically designed for Usenet and BitTorrent users. It serves as a tool that helps you automatically download and organize your favorite TV shows, making it convenient to keep up with your preferred series. Essentially, Prowlarr simplifies the process of finding and managing TV show content from Usenet and BitTorrent sources.

## 🌟 Features

- **Indexer for Usenet and BitTorrent**: Prowlarr is specifically designed for Usenet and BitTorrent users, providing a comprehensive indexing solution.
- **Automatic Content Download**: Prowlarr can automatically download your favorite TV shows as soon as they become available, saving you time and effort.
- **Quality Management**: You can set preferred quality profiles to ensure that you always get the best version of your TV shows.
- **Series Management**: Prowlarr keeps track of your TV show library, making it easy to browse and search for episodes.
- **Calendar View**: The built-in calendar view helps you stay organized by displaying upcoming episodes and season premieres.
- **Notifications**: Prowlarr can send notifications when new episodes are downloaded or when there are issues with your downloads.

## 🚀 Getting Started

To get started with Prowlarr, you can follow the installation instructions in the [official Prowlarr documentation](https://prowlarr.com/#downloads). Once installed, you can access the Prowlarr web interface by opening your browser and navigating to `http://localhost:9696`.

## 📚 Documentation

For more information on how to use Prowlarr and its advanced features, you can refer to the [official Prowlarr documentation](https://github.com/Prowlarr/Prowlarr/wiki)

## 🐳 Docker Install

This folder includes a [Docker Compose template](docker-compose.yml) with permissions and a healthcheck.

```bash
sudo mkdir -p /srv/Media/Prowlarr
cd /srv/Media/Prowlarr
wget https://raw.githubusercontent.com/Nerdy-Technician/Boiler-Plates/main/Docker/Media/Prowlarr/docker-compose.yml
nano docker-compose.yml
```

The template looks like this:

```yaml
services:
  prowlarr:
    image: lscr.io/linuxserver/prowlarr:latest
    container_name: Prowlarr_Indexers
    hostname: Prowlarr_Indexers
    restart: unless-stopped
    environment:
      - TZ=Europe/London # Your time zone
      - PUID=1000 # Host user ID that owns the media (run `id -u`)
      - PGID=1000 # Host group ID that owns the media (run `id -g`)
    ports:
      - "9696:9696" # Change the left side to use a different host port
    volumes:
      - ./config:/config # App config
      - /Archive/Backup:/backup # Backup / archive folder
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:9696/ping"]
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
sudo ufw allow 9696/tcp
```

## 🤝 Contributing

If you would like to contribute to Prowlarr, please check out the [contribution guidelines](https://github.com/Prowlarr/Prowlarr/blob/develop/.github/CONTRIBUTING.md).

## 📃 License

Prowlarr is released under the [GPLv3 license](https://github.com/Prowlarr/Prowlarr/blob/develop/LICENSE.md).