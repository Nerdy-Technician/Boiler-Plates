<p align="center"> <img src="/Images/Media/Radarr.png" alt="Radarr Icon"></p>


# Radarr 🎥

Radarr is a movie collection manager for Usenet and BitTorrent users. It allows you to automatically download and organize your favorite movies, making it easy to keep up with your movie collection.

## 🌟 Features

- **Automatic Movie Downloads**: Radarr can monitor your favorite movies and automatically download new releases as they become available.
- **Quality Management**: You can set preferred quality profiles to ensure that you always get the best version of your movies.
- **Collection Management**: Radarr keeps track of your movie library, allowing you to easily browse and search for movies.
- **Calendar View**: The built-in calendar view helps you keep track of upcoming movie releases.
- **Notifications**: Radarr can send notifications when new movies are downloaded or when there are issues with your downloads.

## 🚀 Getting Started

To get started with Radarr, you can follow the installation instructions in the [official Radarr documentation](https://radarr.video/#downloads). Once installed, you can access the Radarr web interface by opening your browser and navigating to `http://localhost:7878`.

## 📚 Documentation

For more information on how to use Radarr and its advanced features, you can refer to the [official Radarr documentation](https://github.com/Radarr/Radarr/wiki)

## 🐳 Docker Install

This folder includes a [Docker Compose template](docker-compose.yml) with permissions and a healthcheck.

```bash
sudo mkdir -p /srv/Media/Radarr
cd /srv/Media/Radarr
wget https://raw.githubusercontent.com/Nerdy-Technician/Boiler-Plates/main/Docker/Media/Radarr/docker-compose.yml
nano docker-compose.yml
```

The template looks like this:

```yaml
services:
  radarr:
    image: lscr.io/linuxserver/radarr:latest
    container_name: Radarr_Movies
    hostname: Radarr_Movies
    restart: unless-stopped
    environment:
      - TZ=Europe/London # Your time zone
      - PUID=1000 # Host user ID that owns the media (run `id -u`)
      - PGID=1000 # Host group ID that owns the media (run `id -g`)
    ports:
      - "7878:7878" # Change the left side to use a different host port
    volumes:
      - ./config:/config # App config
      - /Videos/Movies:/Movies # Films / movies library
      - /Downloads:/downloads # Download client folder
      - /Archive/Backup:/backup # Backup / archive folder
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:7878/ping"]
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
sudo ufw allow 7878/tcp
```

## 🤝 Contributing

If you would like to contribute to Radarr,[Donate Here!](https://radarr.video/donate)

## 📃 License

Radarr is released under the [GPLv3 license](https://github.com/Radarr/Radarr/blob/develop/LICENSE.md).
