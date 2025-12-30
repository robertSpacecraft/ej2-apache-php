FROM php:apache

RUN apt-get update && apt-get upgrade -y \
    && apt-get install -y vim nano net-tools \
    && rm -rf /var/lib/apt/lists/*

# Web
RUN mkdir -p /var/www/web1
COPY web1/public_html/ /var/www/web1/

# SSL certs (creados fuera del contenedor)
RUN mkdir -p /etc/apache2/ssl
COPY certs/ca_web1.crt /etc/apache2/ssl/ca_web1.crt
COPY certs/ca_web1.key /etc/apache2/ssl/ca_web1.key

# VirtualHost
COPY vhs/web1.conf /etc/apache2/sites-available/web1.conf

# Apache config: SSL + site
RUN a2enmod ssl \
    && a2ensite web1.conf \
    && a2dissite 000-default.conf

EXPOSE 80 443
