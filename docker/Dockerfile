# Dockerfile to build the APACHE webserver in Ubuntu Image

FROM ubuntu:latest

RUN apt-get update -y

RUN DEBIAN_FRONTEND=noninteractive apt-get install apache2 -y

COPY index.html /var/www/html/index.html

EXPOSE 80

ENTRYPOINT ["apachectl", "-D", "FOREGROUND"]
