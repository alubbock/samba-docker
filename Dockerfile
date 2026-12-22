FROM alpine

RUN apk add --update-cache \
    samba-common-tools \
    samba-client \
    samba-server \
    && rm -rf /var/cache/apk/*

VOLUME ["/etc", "/var/cache/samba", "/var/lib/samba", "/var/log/samba",\
        "/run/samba"]

ENTRYPOINT ["smbd", "--foreground", "--debug-stdout", "--no-process-group"]
CMD []
