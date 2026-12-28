FROM lscr.io/linuxserver/tvheadend:latest
COPY channels.m3u /channels.m3u
RUN mkdir -p /tmp/tvheadend && chmod -R 777 /tmp/tvheadend
EXPOSE 9981 9982
ENTRYPOINT ["/usr/bin/tvheadend", "-C", "-c", "/tmp/tvheadend", "--http_port", "9981", "--htsp_port", "9982"]
