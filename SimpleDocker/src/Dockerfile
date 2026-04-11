FROM nginx

WORKDIR /home

COPY nginx/nginx.conf /etc/nginx/
COPY server/mini_server.c .

RUN apt-get update && \
    apt-get install -y gcc spawn-fcgi libfcgi-dev && \
    gcc ./mini_server.c -o mini_server -lfcgi && \
    chmod +x ./mini_server && \
    chown -R nginx:nginx /etc/nginx/nginx.conf /var/cache/nginx /home && \
    touch /var/run/nginx.pid && \
    chown -R nginx:nginx /var/run/nginx.pid && \
    rm -rf /var/lib/apt/lists/*

USER nginx

HEALTHCHECK NONE
ENTRYPOINT ["sh", "-c", "spawn-fcgi -p 8080 ./mini_server && nginx -g 'daemon off;'"]