# OpenArena dedicated server: the upstream image with current Debian security updates applied (upstream rebuilds rarely).
FROM sago007/openarena:latest
LABEL org.opencontainers.image.source="https://github.com/danpowell88/openarena-server"
USER root
RUN apt-get update && apt-get -y upgrade && rm -rf /var/lib/apt/lists/*
USER openarena
