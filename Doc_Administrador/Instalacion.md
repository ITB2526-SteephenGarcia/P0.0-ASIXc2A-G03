# Instalación y despliegue

## 1. Objetivo

Resumen reproducible del despliegue actual de **P.0-ASIXc2A-G03**.

## 2. Orden recomendado

```text
1. Redes
2. R-NCC
3. W-NCC
4. B-NCC
5. F-NCC
6. Clientes
7. Aplicación
8. Seguridad
9. Auditoría
10. Monitorización
11. HTTPS
12. Pruebas
```

## 3. Redes

```text
DMZ      192.168.10.0/24
Intranet 192.168.20.0/24
Backend  192.168.30.0/24
```

Gateways:

```text
DMZ      192.168.10.1
Intranet 192.168.20.1
```

Backend:

```text
W-NCC 192.168.30.1
B-NCC 192.168.30.10
```

B-NCC no se conecta a R-NCC.

## 4. R-NCC

Funciones:

- routing;
- DHCP;
- DNS;
- NAT;
- firewall;
- forwarding.

Direcciones:

```text
DMZ      192.168.10.1
Intranet 192.168.20.1
```

Validar:

```bash
ip a
ip route
sysctl net.ipv4.ip_forward
sudo systemctl status isc-dhcp-server
sudo systemctl status bind9
sudo ufw status numbered
sudo iptables -t nat -L POSTROUTING -n -v
```

Forwarding relevante:

```text
Intranet -> W-NCC:80
Intranet -> W-NCC:443
Intranet -> F-NCC:21
```

## 5. DNS

Zona:

```text
asix3jyt.local
```

Registros:

```text
r-ncc.asix3jyt.local -> 192.168.20.1
w-ncc.asix3jyt.local -> 192.168.10.10
f-ncc.asix3jyt.local -> 192.168.10.20
```

Los clientes usan `192.168.20.1`.

## 6. W-NCC

Direcciones:

```text
DMZ     192.168.10.10
Backend 192.168.30.1
```

Software:

```bash
sudo apt install nginx php8.1 php8.1-fpm php8.1-mysql
```

Webroot:

```text
/var/www/html
```

Configuración sensible:

```text
/var/www/config
```

Validar:

```bash
sudo nginx -t
sudo systemctl status nginx
sudo systemctl status php8.1-fpm
```

## 7. B-NCC

Dirección:

```text
192.168.30.10/24
```

MySQL:

```text
192.168.30.10:3306
```

`bind-address` debe limitar MySQL a la interfaz backend.

UFW:

```text
192.168.30.1 -> 3306/tcp
192.168.30.1 -> 22/tcp
```

Datos validados:

```text
889 filas
~622 register_id distintos
```

## 8. F-NCC

Dirección:

```text
192.168.10.20
```

Servicio:

```text
FTP 21/tcp
inetd.service
```

Comprobar:

```bash
sudo systemctl status inetd
sudo ss -lntp | grep :21
```

## 9. Windows

Configuración validada:

```text
IP      192.168.20.100
Gateway 192.168.20.1
DNS     192.168.20.1
```

Pruebas:

```powershell
ipconfig /all
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
Test-NetConnection 192.168.10.20 -Port 21
```

## 10. Linux

Configuración:

```text
IP      192.168.20.20
Gateway 192.168.20.1
DNS     192.168.20.1
```

Pruebas:

```bash
ip a
ip route
nslookup w-ncc.asix3jyt.local
curl -I https://w-ncc.asix3jyt.local
nc -zv 192.168.10.20 21
```

La validación HTTPS sin `-k` requiere confiar en la CA interna.

## 11. Aplicación

Elementos principales:

```text
/login.php
/logout.php
/dashboard.php
/equipaments/
/monitoring.php
/audit/
/api/
```

Roles:

```text
lector
admin
```

Las rutas de escritura requieren rol admin.

## 12. Auditoría

Tabla:

```text
audit_log
```

Eventos:

```text
LOGIN_SUCCESS
LOGIN_FAILED
LOGOUT
CREATE
UPDATE
DELETE
```

## 13. Monitorización

Componentes principales:

```text
includes/monitor_engine.php
includes/monitor_mail.php
bin/monitor-worker.php
api/status.php
api/incidents.php
api/monitor-history.php
```

Timer:

```text
asix-monitor.timer
```

Política:

```text
check      5 s
DOWN       2 fallos
RECOVERED  2 OK
heartbeat  5 min
contexto   5 antes / 5 después
```

## 14. HTTPS

URL:

```text
https://w-ncc.asix3jyt.local/
```

NGINX:

```text
80  -> redirect 301
443 -> HTTPS
```

TLS:

```text
TLSv1.2
TLSv1.3
```

CA:

```text
ASIX G03 Internal CA
```

Validar:

```bash
sudo nginx -t
sudo ss -lntp | grep -E ':80|:443'
curl -I http://192.168.10.10
curl -k -I https://192.168.10.10
```

Desde Windows:

```powershell
Test-NetConnection 192.168.10.10 -Port 443
```

## 15. Orden de pruebas

```text
Interfaces
-> routing
-> DHCP
-> DNS
-> NAT
-> firewall
-> HTTPS
-> MySQL
-> FTP
-> login
-> roles
-> CRUD
-> auditoría
-> monitorización
-> recuperación
```

## 16. Criterio final

El despliegue se considera operativo cuando la red, los servicios, la aplicación, la seguridad, HTTPS y la monitorización responden según el juego de pruebas.

Consultar:

- [Arquitectura](./Arquitectura.md)
- [Seguridad](./Seguridad-Firewall.md)
- [HTTPS](./HTTPS-TLS.md)
- [Monitorización](./Monitorizacion.md)
