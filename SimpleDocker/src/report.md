## Part 1. Готовый докер

- Установка докер-образа с nginx

![docker_pull](screens/docker_pull.png)

- Проверка наличия докер-образа 

![docker_images](screens/docker_images.png)

- Запуск докер-образа

![docker_run](screens/docker_run.png)

- Проверка запуска 

![docker_ps](screens/docker_ps.png)

- Размер контейнера, список замапленных портов и ip контейнера

```sudo docker inspect 3a3c81c0aec8```

![size](screens/size.png)

![ports](screens/ports.png)

![ip](screens/ip.png)

- Остановка докер-контейнера

![docker_stop](screens/docker_stop.png)

- Проверка остановки

![docker_ps2](screens/docker_ps2.png)

- Запуск докера с портами 80 и 443 в контейнере, замапленными (проброшенными) на такие же порты на локальной машине

![docker_run_ports](screens/docker_run_ports.png)

- Проверка запуска

![docker_ps_ports](screens/docker_ps_ports.png)

- В браузере по адресу localhost:80 выходит nginx.

![welcome_nginx](screens/welcome_nginx.png)

- Перезапуск контейнера и проверка процесса

![restart_check](screens/restart_check.png)

## Part 2. Операции с контейнером

- Команда ```exec``` используется для выполнения команд внутри контейнера.

![nginx_conf](screens/nginx_conf.png)

- Создаю файл на локальной машине и настраиваю отдачу статуса сервера nginx. Закомментировала строчку include /etc/nginx/conf.d/*.conf, чтобы не возникало конфликтов, т.к. мой сервер слушает 80 порт, а в файле default.conf, как раз этот порт и используется.

![nginx_status](screens/nginx_status.png)

- Копирую файл локальной машины в контейнер

![docker_cp](screens/docker_cp.png)

- Чтобы перезагрузить nginx, передаю ему команду перезапуска ```nginx -s reload```

![nginx_reload](screens/nginx_reload.png)

- ```localhost:80/status``` проверяю статус

![localhost_status](screens/localhost_status.png)

- Экспорт контейнера

![docker_export](screens/docker_export.png)

- Остановка контейнера

![docker_stop2](screens/docker_stop2.png)

- Удаление докер-образа

    -f - принудительное удаление (т.к. образ используется для существующих контейнеров) 

![docker_rmi](screens/docker_rmi.png)

- Удаление остановленного контейнера

    Другое название (reverent_shamir), т.к. переделала задания проекта, чтобы удалить образ, не удаляя контейнеры (допустила ошибку, удалив контейнеры).

![docker_rm](screens/docker_rm.png)

- ```docker import``` импортирует **образ**

![nginx_imported](screens/nginx_imported.png)

- Запускаю контейнер

При импортировании контейнера метаданные не сохраняются, соответственно докер не понимает, какую команду необходимо выполнить (```no command specified```).

```nginx -g "daemon off;"``` необходимо для того, чтобы докер не завершал свой процесс сразу. Эта команда запускает Nginx в foreground-режиме (процесс продолжает работать). 

![docker_run2](screens/docker_run2.png)

- ```localhost:80/status```

![localhost_status2](screens/localhost_status2.png)

--------------------------------------------------------------------
(По заданию не требуется, но для себя запишу)

## Part 3. Мини веб-сервер

- Проверка работы сервера на локальной машине

![part3_0](screens/part3_0.png)

- Запуск контейнера, прослушивающего 81 порт

![part3_1](screens/part3_1.png)

- Перенос файла, установка необходимых библиотек

![part3_2](screens/part3_2.png)

- Компиляция файла с кодом для сервера

![part3_3](screens/part3_3.png)

- Запуск сервера

![part3_4](screens/part3_4.png)

- Заветная надпись

![Hello_world](screens/Hello_world.png)

## Part 4. Свой докер

- Сборка написанного докер образа и проверка

```docker build -t deonande:latest .```

![my_docker](screens/my_docker.png)

- Запуск контейнера

```docker run -d -p 80:81 -v $(pwd)/nginx/nginx.conf:/etc/nginx/nginx.conf deonande:latest```

![run_my_docker](screens/run_my_docker.png)

- Hello, world!

![hello_world2](screens/hello_world2.png)

- Добавила отдачу статуса сервера в конфигурационный файл + перезапустила контейнер

![restart_my_docker](screens/restart_my_docker.png)

![status_check](screens/status_check.png)

## Part 5. Dockle

- Исправила ошибки и предупредения

```export DOCKER_CONTENT_TRUST=1```

```docker build -t deonande:new .```

```dockle -ak NGINX_GPGKEYS -ak NGINX_GPGKEY_PATH deonande:new```

![dockle](screens/dockle.png)

## Part 6. Базовый Docker Compose

- Поскольку возникли проблемы с правами доступа, пришлось изменить Dockerfile (проверку Dockle прошел успешно)

```chmod +x ./mini_server``` - разрешаю исполнение файла любым пользователем

```chown -R nginx:nginx /etc/nginx/nginx.conf /var/cache/nginx /home``` - меняет владельца всех этих файлов и директорий на пользователя nginx, тк запускаю не от root (иначе не позволит)

```touch /var/run/nginx.pid``` - создаёт пустой файл, который будет использоваться nginx для записи PID

```chown -R nginx:nginx /var/run/nginx.pid``` - юзер без root не может писать PID (нужны права)

- Также пришлось добавить "sh", "-c" в ENTRYPOINT, чтобы команды выполнялись одновременно, иначе контейнер с веб-сервером сразу завершил бы свою работу

![last_hello](screens/last_hello.png)