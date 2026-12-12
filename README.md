# DavMail Docker (Multi-Arch)

[![Build & Push DavMail Multi-Arch](https://github.com/TheAndrewSAMA/davmail-docker/actions/workflows/build-davmail.yml/badge.svg)](https://github.com/TheAndrewSAMA/davmail-docker/actions/workflows/build-davmail.yml)

Lightweight multi-architecture (`linux/amd64`, `linux/arm64`) Docker image for [DavMail](https://davmail.sourceforge.net/), based on `eclipse-temurin:21-jre-alpine` and automatically updated whenever a new release is published on SourceForge.

## Supported Architectures
- `linux/amd64`
- `linux/arm64` (e.g., Raspberry Pi 4/5, ARM servers)

## Docker Compose

```yaml
services:
  davmail:
    image: ghcr.io/theandrewsama/davmail-server:latest
    container_name: davmail
    restart: unless-stopped
    environment:
      - TZ=Europe/Rome
    ports:
      - "1025:1025" # SMTP
      - "1080:1080" # CalDAV / CardDAV
      - "1110:1110" # POP3
      - "1143:1143" # IMAP
      - "1389:1389" # LDAP
    volumes:
      - ./config:/config
```

## Docker Run

```bash
docker run -d \
  --name davmail \
  --restart unless-stopped \
  -e TZ=Europe/Rome \
  -p 1025:1025 \
  -p 1080:1080 \
  -p 1110:1110 \
  -p 1143:1143 \
  -p 1389:1389 \
  -v $(pwd)/config:/config \
  ghcr.io/theandrewsama/davmail-server:latest
```

## Configuration
Place your `davmail.properties` file inside the folder mounted to `/config`.
For headless container usage, make sure the following options are enabled:

```properties
davmail.server=true
davmail.allowRemote=true
```

## Automated Updates
A GitHub Actions workflow checks the official SourceForge RSS feed daily. Whenever a new DavMail release is detected and not yet present on `ghcr.io`, it builds and pushes multi-arch images tagged with both `:<version>` and `:latest`.
