FROM fedora:latest
RUN dnf -y install httpd
RUN mkdir -p /structure
RUN chmod 777 /structure
RUN su -s /bin/sh sync -c "mkdir -p /structure/sync-work"
RUN su -s /bin/sh nobody -c "mkdir -p /structure/nobody-work"
RUN useradd collin
COPY index.html /var/www/html/index.html
EXPOSE 80
ENTRYPOINT /usr/sbin/httpd -DFOREGROUND
