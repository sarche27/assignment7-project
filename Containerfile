FROM fedora:latest
RUN dnf -y install httpd
RUN mkdir -p /structure
RUN chmod 777 /structure
USER sync
RUN mkdir -p /structure/sync-work
USER nobody
RUN mkdir -p /structure/nobody-work
USER root
RUN useradd collin
COPY index.html /var/www/html/index.html
EXPOSE 80
ENTRYPOINT /usr/sbin/httpd -DFOREGROUND
