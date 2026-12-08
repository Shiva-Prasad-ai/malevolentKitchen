FROM nginxinc/nginx-unprivileged:alpine

USER root
RUN apk update && apk upgrade && rm -rf /var/cache/apk/*

USER 101

COPY index.html favicon.ico favicon.png sukuna_clean.png /usr/share/nginx/html/

EXPOSE 8080
