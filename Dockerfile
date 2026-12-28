FROM lscr.io/linuxserver/tvheadend:latest
COPY channels.m3u /channels.m3u
EXPOSE 9981 9982
