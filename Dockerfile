FROM lscr.io/linuxserver/tvheadend:latest
RUN curl -fsSL https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 -o /usr/local/bin/cloudflared && chmod +x /usr/local/bin/cloudflared
COPY channels.m3u /channels.m3u
RUN printf '%s\n' '#!/bin/sh' 'cloudflared tunnel --no-autoupdate --url http://127.0.0.1:9981 &' 'exec /init' > /start.sh && chmod +x /start.sh
EXPOSE 9981 9982
ENTRYPOINT ["/start.sh"]
