FROM nginx

WORKDIR /home

COPY nginx/nginx.conf /etc/nginx/
COPY server/mini_server.c .

RUN apt-get update && apt-get install -y libfcgi-dev spawn-fcgi gcc && gcc ./mini_server.c -o mini_server -lfcgi

CMD spawn-fcgi -p 8080 ./mini_server && nginx -g 'daemon off;'