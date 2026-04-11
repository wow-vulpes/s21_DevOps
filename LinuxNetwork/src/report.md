## Part 1. Инструмент ipcalc

### 1.1. Сети и маски

1. **Адрес сети 192.167.38.54/13:**

![address](screens/address.png)

2. **Перевод масок**
- **Маска 255.255.255.0:**

*префикс* - 24

*двоичная запись* - 11111111.11111111.11111111.0000000

![netmask](screens/netmask.png)

- **Маска 255.255.255.0/15:**

*обычная запись* - 255.254.0.0.

*двоичная запись* - 11111111.11111110.00000000.00000000

![netmask15](screens/netmask15.png)

- **Маска 11111111.11111111.11111111.11110000**

    Перевожу из двоичного вида в десятичный для обычной записи, считаю количество 1 в двоичной записи для префикса (значащие биты сети).

*обычная запись* - 255.255.255.240

*префикс* - 28

3. **Минимальный и максимальный хост в сети 12.167.38.4**

- **Маска /8**

*min* - 12.0.0.1

*max* - 12.255.255.254

![minmax8](screens/minmax8.png)

- **Маска  11111111.11111111.00000000.00000000**

    Узнаю префикс подсчетом значащих битов в маске -> 16

*min* - 12.167.0.1.

*max* - 12.167.255.254

![minmax16](screens/minmax16.png)

- **Маска  255.255.254.0**

    Узнаю префикс, переводом маски в двоичный вид и подсчетом значащих битов -> 11111111.11111111.11111110.0 -> 23

*min* - 12.167.38.1

*max* - 12.167.39.254

![minmax23](screens/minmax23.png)

- **Маска  /4**

*min* - 0.0.0.1

*max* - 15.255.255.254

![minmax4](screens/minmax4.png)

### 1.2. localhost

Можно:
- 127.0.0.2
- 127.1.0.1

Нельзя:
- 194.34.23.100
- 128.0.0.1

### 1.3. Диапазоны и сегменты сетей

- Под публичные: 134.43.0.2,  172.0.2.1, 192.172.0.1, 172.68.0.2, 192.169.168.1

- Под частные можно использовать: 10.0.0.45, 192.168.4.2, 172.20.250.4, 172.16.255.255, 10.10.10.10

- Возможные шлюзы для сети **10.10.0.0/18**: 10.10.0.2, 10.10.10.10, 10.10.1.255

## Part 2. Статическая маршрутизация между двумя машинами

```ip a```

**ws1**: 

![ws1_ipa](screens/ws1_ipa.png)

**ws2**:

![ws2_ipa](screens/ws2_ipa.png)

------------------------------------------------------------------------------

- **enp0s3** - сетевой интерфейс, соответствующий внутренней сети на обеих машинах (en - Ethernet, p0 - префикс 0, s3 - слот 3).

- Изменяю файл ***etc/netplan/00-installer-config.yaml***

```sudo vim etc/netplan/00-installer-config.yaml```

**ws1**:

![ws1_addresschange](screens/ws1_addresschange.png)

**ws2**:

![ws2_addresschange](screens/ws2_addresschange.png)

```sudo netplan apply```

------------------------------------------------------------------------------
### 2.1. Добавление статического маршрута вручную

- Добавляю **статический маршрут** с помощью:

```sudo ip r add 172.24.116.8 dev enp0s3``` (для ws1)

```sudo ip r add 192.168.100.10 dev enp0s3``` (для ws2)

- Проверяю пинг (3 пакета)

```ping -c 3```

**ws1:**

![ws1_ipradd_ping](screens/ws1_ipradd_ping.png)

**ws2:**

![ws2_ipradd_ping](screens/ws2_ipradd_ping.png)

------------------------------------------------------------------------------
### 2.2. Добавление статического маршрута с сохранением

- Изменяю файл, добавляя routes

```sudo vim etc/netplan/00-installer-config.yaml```

**ws1:**

![ws1_routes](screens/ws1_routes.png)

**ws2:**

![ws2_routes](screens/ws2_routes.png)

```sudo netplan apply```

- Проверяю пинг (3 пакета)

```ping -c 3```

**ws1:**

![ws1_file_ping](screens/ws1_file_ping.png)

**ws2:**

![ws2_file_ping](screens/ws2_file_ping.png)

## Part 3. Утилита iperf3

### 3.1. Скорость соединения

- 8 Mbps = 1 MB/s
- 100 MB/s = 800000 Kbps
- 1 Gbps = 1000 Mbps.

### 3.2. Утилита iperf3

- Сперва запускаю сервер на ws2 с помощью ```iperf3 -s```, затем клиента на ws1.

**Запуск клиента на ws1**:

![ws1_client](screens/ws1_client.png)

**Запуск сервера на ws2. Соединение от клиента принято**:

![ws2_server](screens/ws2_server.png)

## Part 4. Сетевой экран

### 4.1. Утилита iptables

```sudo touch /etc/firewall.sh```

```sudo vim /etc/firewall.sh```

**ws1:**

![firewall1_file](screens/firewall1_file.png)

**ws2:**

![firewall2_file](screens/firewall2_file.png)

```sudo chmod +x /etc/firewall.sh```

```sudo /etc/firewall.sh```

**ws1:**

![firewall1](screens/firewall1.png)

**ws2:**

![firewall2](screens/firewall2.png)

- Правила обрабатываются по порядку. Когда пакет проходит через цепочку, он *обрабатывается первым подходящим правилом*, и дальнейшая обработка останавливается. Таким образом, в данном случае по цепочке OUTPUT (для обработки исходящих пакетов) у ws1 пинга не будет, а у ws2 будет.

### 4.2. Утилита nmap

**ws1:**

- Проверяю работу сети на ws2 (пингуется)

![nmap1](screens/nmap1.png)

**ws2:**

- Аналогично проверяю работу сети на ws1 (не пингуется)

![nmap2](screens/nmap2.png)

## Part 5. Статическая маршрутизация сети

### 5.1. Настройка адресов машин

- Перед началом настройки маршрутизации меняю названия текущих сетевых интерфейсов на eth0 у машин и на eth0 и eth1 у роутеров.

- После чего приступаю к настройке сети:

```sudo vim /etc/netplan/00-installer-config.yaml```

```sudo netplan apply```

- **ws11**:

![ws11_netplan](screens/ws11_netplan.png)

- **ws21**:

![ws21_netplan](screens/ws21_netplan.png)

- **ws22**:

![ws22_netplan](screens/ws22_netplan.png)

- **r1**:

![r1_netplan](screens/r1_netplan.png)

- **r2**:

![r2_netplan](screens/r2_netplan.png)

- Проверка адресов машин и пинг ws22-ws21, r1-ws11

```ip -4 a```

```ping -c 3 адрес_машины```

- **ws11**:

![ws11_ip_ping](screens/ws11_ip_ping.png)

- **ws21**:

![ws21_ip_ping](screens/ws21_ip_ping.png)

- **ws22**:

![ws22_ip_ping](screens/ws22_ip_ping.png)

- **r1**:

![r1_ip_ping](screens/r1_ip_ping.png)

- **r2**:

![r2_ip](screens/r2_ip.png)

### 5.1. Включение переадресации IP-адресов

```sudo sysctl -w net.ipv4.ip_forward=1```

- **r1**

![r1_sysctl](screens/r1_sysctl.png)

- **r2**

![r2_sysctl](screens/r2_sysctl.png)

``` sudo vim /etc/sysctl.conf```

```net.ipv4.ip_forward=1```

- **r1**

![r1_sysctl_file](screens/r1_sysctl_file.png)

- **r2**

![r2_sysctl_file](screens/r2_sysctl_file.png)

```sudo sysctl -p```

### 5.3. Установка маршрута по умолчанию

- ```default``` был добавлен ранее, см. прошлые скриншоты с файлами *00-installer-config.yaml*

```ip r```

- **ws11**:

![ws11_ipr](screens/ws11_ipr.png)

- **ws21**:

![ws21_ipr](screens/ws21_ipr.png)

- **ws22**:

![ws22_ipr](screens/ws22_ipr.png)

- **ping ws11-r2**

```ping 10.100.0.12``` (на ws11)

![ping_r2](screens/ping_r2.png)

```tcpdump -tn -i eth0``` (на r2)

![tcpdump_eth0](screens/tcpdump_eth0.png)

### 5.4. Добавление статических маршрутов

- Статические маршруты в файлах конфигураций были добавлены ранее, см. скрины с *00-installer-config.yaml*.

```ip r```

- **r1:**

![ip_r_r1](screens/ip_r_r1.png)

- **r2:**

![ip_r_r2](screens/ip_r_r2.png)

```ip r list```

- Есть принцип маршрутизации, ***longest prefix match***, согласно которому система выбирает маршрут по наиболее специфичному совпадению. Чем точнее совпадение маски сети, тем выше приоритет маршрута. Маршрут по умолчанию (0.0.0.0/0) имеет маску /0 - самую "широкую", следовательно его приоритет меньше.

![ip_r_list_ws11](screens/ip_r_list_ws11.png)


### 5.5 Построение списка маршрутизаторов

```tcpdump -tnv -i eth0```

```traceroute 10.20.0.10```

![tcpdump_traceroute](screens/tcpdump_traceroute.png)

- *traceroute* использует UDP пакеты и отправляет их с TTL(1,2,3...). Каждый маршрутизатор, через который будет проходить пакет уменьшает TTL(Time To Live) на единицу. При TTL=0 пакет уничтожается, а отправителю отсылается сообщение Time Exceeded. Так traceroute узнаёт адрес каждого узла на пути. Каждый раз отправляется по три пакета и для каждого из них измеряется время прохождения. Пакет отправляется на случайный порт, который, скорее всего, не занят. Когда утилита traceroute получает сообщение от целевого узла о том, что порт недоступен трассировка считается завершенной.

### 5.6 Использование протокола ICMP при маршрутизации

```tcpdump -n -i eth0 icmp```

```ping -c 1 10.30.0.111```

![tcpdump_ping](screens/tcpdump_ping.png)

## Part 6. Динамическая настройка IP с помощью DHCP

- Настройка конфигурации службы DHCP 

![r2_dhcpd](screens/r2_dhcpd.png)

- Настройка конфигурации DNS

![nameserver](screens/r2_nameserver.png)

- Перезагрузка службы DHCP

![r2_isc](screens/r2_isc.png)

- DHCP должен был динамически выделить адрес, но поскольку у меня был только один адаптер (Internal Network) и сетевой интерфейс под этот адаптер имел статический адрес (неизменяемый), я добавила еще один для динамического определения на машинах ws11, ws21, ws22 (enp0s8: dhcp4: true).

```sudo reboot``` на ws21

- DHCP определил адрес для ws21

![ws21_dhcp](screens/ws21_dhcp.png)

![ping_ws11_ws22](screens/ping_ws11_ws22.png)

- Чтобы сменить мак-адрес, захожу в настройки сети виртуальной машины. После этого изменяю конфигурационный файл:

![macaddress](screens/macaddress.png)

- Для r1: 

![r1_dhcpd](screens/r1_dhcpd.png)

![r1_nameserver](screens/r1_nameserver.png)

![r1_isc](screens/r1_isc.png)

```sudo reboot``` на ws11

![ws11_dhcp](screens/ws11_dhcp.png)

- Обновление ip адреса:

```ip a```, чтобы посмотреть ip до и после

```sudo dhclient -r``` 

-r явно освобождает адрес и после этого клиент завершает работу

```sudo dhclient```, чтобы получить новый ip

### До

![new_ip](screens/new_ip.png)

### После

![new_ip2](screens/new_ip2.png)

## Part 7. NAT

- Делаю сервер Apache2 общедоступным

- **ws22:**

![ws22_apache2](screens/ws22_apache2.png)

- **r1:**

![r1_apache2](screens/r1_apache2.png)

- Запускаю веб-сервер Apache командой

```service apache2 start```

- **ws22:**

![ws22_service](screens/ws22_service.png)

- **r1:**

![r1_service](screens/r1_service.png)

- Создание фаервола

```sudo vim /etc/firewall.sh```

- **r2:**

![r2_firewall](screens/r2_firewall.png)

```sudo chmod +x /etc/firewall.sh```

```sudo /etc/firewall.sh```

- Не пингуется r1

![ws22_ping_r1](screens/ws22_ping_r1.png)

- Разрешение маршрутизации всех пакетов протокола ICMP

![r2_icmp](screens/r2_icmp.png)

- Пингуется r1

![ws22_ping_r1_2](screens/ws22_ping_r1_2.png)

- Настройка SNAT и DNAT:

- Разрешила трафик для установленных соединений

```iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT```

- Разрешила пересылку (FORWARD) пакетов через r2 к ws22 на порт 80 и 22

![firewall_7](screens/firewall_7.png)

```sudo chmod +x /etc/firewall.sh```

```sudo /etc/firewall.sh```

- Проверка

```telnet адрес порт```

Чтобы продолжить работу, нужно нажать любую клавишу, затем enter.

- **ws22:**

![telnet_SNAT](screens/telnet_SNAT.png)

- **r1**

![telnet_DNAT](screens/telnet_DNAT.png)

## Part 8. Дополнительно. Знакомство с **SSH Tunnels**

- Запуск скрипта на r2

```sudo chmod +x /etc/firewall.sh```

```sudo /etc/firewall.sh```

- Настройка веб-сервера на ws22

```sudo /etc/apache2/ports.conf```

![localhost80](screens/localhost80.png)

```sudo systemctl restart apache2```

- **Local TCP**

на ws22: ```ssh 10.20.0.10``` (перехожу на ws21)

```ssh -L 8080:127.0.0.1:80 10.20.0.20```

![local_tcp](screens/local_tcp.png)

*Проверка соединения:*

![telnet_ltcp](screens/telnet_ltcp.png)

- **Remote TCP**

на ws22 (делаем с ws22, т.к. он за NAT):

```ssh -R 8080:127.0.0.1:80 10.10.0.2```

![remote_tcp](screens/remote_tcp.png)

на ws11:

![telnet_remote](screens/telnet_remote.png)