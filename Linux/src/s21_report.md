## Part 1. Установка ОС
- версия установленной Ubuntu

![version](screens/version.png)

## Part 2. Создание пользователя
- команда для создания пользователя

![useradd](screens/useradd.png)

- добавление пользователя в группу

![add_to_group](screens/add_to_group.png)

- новый пользователь в выводе команды ```cat /etc/passwd```

![etc_passwd](screens/etc_passwd.png)

## Part 3. Настройка сети ОС

- Изменение имени машины (хоста): чтобы после перезапуска сохранилось название, необходимо отредактировать файлах конфигурации.

![hostname1](screens/hostname1.png)

![hostname2](screens/hostname2.png)

![hosts1](screens/hosts1.png)

![hosts2](screens/hosts2.png)

- Установка временной зоны

![timezone](screens/timezone.png)

- Названия сетевых интерфейсов

    Один из самых популярных виртуальных сетевых интерфейсов — loopback. Его используют для подключения приложений и процессов на одном компьютере к другим приложениям и процессам. Во многих операционных системах он обозначается как адаптер lo с IP-адресом 127.0.0.1.

    Все TCP/IP реализации поддерживают 'loopback'-механизмы, которые реализуют виртуальный сетевой интерфейс исключительно программно и не связаны с каким-либо оборудованием, но при этом полностью интегрированы во внутреннюю сетевую инфраструктуру компьютерной системы. Любой трафик, который посылается компьютерной программой на интерфейс loopback, тут же получается тем же интерфейсом. 

![names_ni](screens/names_ni.png)

- ip устройства, DHCP

DHCP (Dynamic Host Configuration Protocol) — это сетевой протокол, используемый для автоматического назначения IP-адресов и других сетевых параметров (например, шлюза, маски подсети и DNS-серверов) устройствам в сети.

![ip](screens/ip.png)

- ip адрес шлюза

*Внешний*

![externalip](screens/externalip.png)

*Внутренний*

![internalip](screens/internalip.png)

- задать статичные ip, gw, dns

    Ubuntu 18.04 LTS и более поздние версии используют Netplan для управления конфигурацией сети. Конфигурация Netplan управляется файлами .yaml, расположенными в каталоге /etc/netplan.

![static](screens/static.png)

![save](screens/save.png)

*ping*

![1111](screens/1111.png)

![yaru](screens/yaru.png)

## Part 4. Обновление ОС

- обновить системные пакеты

![upgrade](screens/upgrade.png)

## Part 5. Использование команды sudo

- ```sudo``` - это команда, которая позволяет запускать программы от имени других пользователей, а также от имени суперпользователя.

- добавление пользователя в группу sudo

    ![sudogroup](screens/sudogroup.png)

- изменяю hostname

```sudo hostnamectl set-hostname bubunta``` чтобы изменить имя

![changehostname](screens/changehostname.png)

## Part 6. Установка и настройка службы времени

- время синхронизировано

![synchtime](screens/synchtime.png)

## Part 7. Установка и использование текстовых редакторов

- создание файлов и запись в них ника

![vim](screens/vim.png)

![nano](screens/nano.png)

![mcedit](screens/mcedit.png)

- замена в файле ника на "21 School 21"

![vim21](screens/vim21.png)

![nano21](screens/nano21.png)

![mcedit21](screens/mcedit21.png)

- поиск слова School

/pattern
![vimfind](screens/vimfind.png)

![nanofind](screens/nanofind.png)

![mceditfind](screens/mceditfind.png)

- замена слова на другое

![vimreplace](screens/vimreplace.png)

![nanoreplace](screens/nanoreplace.png)

![mceditreplace](screens/mceditreplace.png)

## Part 8. Установка и базовая настройка SSHD

- установка

```sudo apt install openssh-server```

- запуск ssh

```sudo systemctl start ssh```

- автостарт

```sudo systemctl enable ssh```

- изменить порт на 2022

```sudo nano /etc/ssh/sshd_config```

![changeport](screens/changeport.png)

- Команда ps позволяет просмотреть список процессов в Linux. Чтобы посмотреть наличие процесса sshd с помощью команды ps, использую ключ -C. Он позволяет посмотреть родительский и дочерние процессы по имени.

```ps -C sshd```

**-t** выводит список активных портов TCP

**-a** список всех портов, ожидающих соединения

**-n** адреса и номера портов в числовом формате через точку вместо использования сетевых имен

![netstattan](screens/netstattan.png)

1) Используемый протокол передачи данных - TCP.
2) Recv-Q - это очередь приема. Это входящие байты, которые были получены и помещены в буфер. В данном случае ничего не было получено.
3) Send-Q - очередь отправки. Показывает байты, которые готовы к отправке. В данном случае ничего не будет отправлено.
4) Local Address - информация об адресе локального конца соединения.

    IP-адрес номер 0.0.0.0 - это немаршрутизируемый адрес IPv4. В основном используется в качестве адреса по умолчанию или адреса-заместителя. Он действует как запасной вариант до тех пор, пока не будет назначен действительный, маршрутизируемый IP-адрес. В локальной сети 0.0.0.0 используется в качестве адреса источника в широковещательной рассылке IPv4, которая используется для передачи данных всем устройствам в локальной сети.

    2022 - номер порта.

5)  Foreign Address - адрес и номер порта удалённого конца сокета. 

    \* - для любого порта.

6) State - состояние сокета.

    LISTEN - прослушивается (обрабатываются входящие соединения).

## Part 9. Установка и использование утилит top, htop

```top```

![top](screens/top.png)

1) uptime - 3:36
2) количество авторизованных пользователей - 1
3) среднюю загрузку системы - 0,06, 0,01, 0,00
4) общее количество процессов - 122
5) загрузку cpu - 0,1 us, 0,0 sy, 0,0 ni, 99,9 id, 0,0 wa, 0,0 hi, 0,0 si, 0,0 st
6) загрузку памяти - 7755,5 total, 7161,4 free, 180,8 used, 413,3 buff/cache
7) pid процесса занимающего больше всего памяти - 1443 или 1 (одинаково по памяти 0,1)
8) pid процесса, занимающего больше всего процессорного времени - 1443 (0,3)

```htop```

PID

![pid](screens/pid.png)

PERCENT_CPU

![percent_cpu](screens/percent_cpu.png)

PERCENT_MEM

![percent_mem](screens/percent_mem.png)

TIME

![time](screens/time.png)

sshd

![sshd](screens/sshd.png)

syslog

![syslog](screens/syslog.png)

Добавить hostname, clock (time), uptime можно, нажав F2 (setup).

![setup](screens/setup.png)

## Part 10. Использование утилиты fdisk

![fdisk](screens/fdisk.png)

- название: /dev/sda
- размер: 25 GiB
- количество секторов: 52428800

![swap](screens/swap.png)

- swap: 0B, т.к. swap не настроен (пространства подкачки нет)

## Part 11. Использование утилиты df

```df```

- размер раздела: 11758760 (1K-blocks)
- размер занятого пространства: 2964940 блока
- размер свободного пространства: 8174712 блока
- процент использования: 27%
-  единица измерения: блоки (каждый блок 1 килобайт)

```df -Th```

- размер раздела: 12 G
- размер занятого пространства: 2,9 G
- размер свободного пространства: 7,8 G
- процент использования: 27%
- тип файловой системы: /dev/mapper/ubuntu--vg--ubuntu--lv

## Part 12. Использование утилиты du

```du```

**-s** - общий размер

**-h** - человекочитаемый вид

**-a** - размер каждого файла

```du -sh```

![dush](screens/dush.png)

```du -ah```

![duah](screens/duah.png)

## Part 13. Установка и использование утилиты ncdu

```sudo apt install ncdu```

```ncdu \home```

![ncduhome](screens/ncduhome.png)

```ncdu \var```

![ncduvar](screens/ncduvar.png)

```ncdu \var\log```

![ncduvarlog](screens/ncduvarlog.png)

## Part 14. Работа с системными журналами

```sudo less``` - чтобы просмотреть файлы

После просмотра файлов нашла необходимую информацию в auth.log

- время последней успешной авторизации: 13:01:40 (22 июня)
- имя пользователя: deonande
- метод входа в систему: login

![authlog](screens/authlog.png)

```sudo systemctl restart ssh```

В том же файле:

![sshrestart](screens/sshrestart.png)

## Part 15. Использование планировщика заданий CRON

```crontab -e```

С помощью nano редактирую файл

![adduptime](screens/adduptime.png)

В syslog есть записи о выполнении задачи с заданной периодичностью (2 минуты):

![twonotes](screens/twonotes.png)

- список задач

![tasks](screens/tasks.png)

```crontab -r``` чтобы удалить задачи

Задачи удалены:

![emptylist](screens/emptylist.png)