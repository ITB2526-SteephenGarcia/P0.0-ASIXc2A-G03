# Mantenimiento de la infraestructura

## Comprobación rápida

### R-NCC

```bash
ip a
ip route
sysctl net.ipv4.ip_forward
sudo ufw status numbered
sudo systemctl status bind9
sudo systemctl status isc-dhcp-server
```

### W-NCC

```bash
sudo nginx -t
sudo systemctl status nginx
sudo systemctl status php8.1-fpm
sudo ss -lntp | grep -E ':80|:443'
systemctl status asix-monitor.timer --no-pager
```

### B-NCC

```bash
sudo systemctl status mysql
sudo ss -lntp | grep 3306
```

### F-NCC

```bash
sudo systemctl status inetd
sudo ss -lntp | grep :21
```

## HTTPS

URL oficial:

```text
https://w-ncc.asix3jyt.local
```

Validar redirección:

```bash
curl -I http://192.168.10.10
```

Validar HTTPS local:

```bash
curl -k -I https://192.168.10.10
```

No mover ni copiar claves privadas a clientes.

## Monitorización

Timer:

```text
asix-monitor.timer
```

Frecuencia: 5 s.

Comprobación manual:

```bash
sudo -u www-data php /var/www/html/bin/monitor-worker.php
```

Estado temporal:

```text
/var/lib/asix-monitor/state.json
```

No borrar este fichero durante operación normal salvo mantenimiento controlado.

## Base de datos

La aplicación espera aproximadamente:

```text
889 filas MySQL
622 equipamientos únicos
```

No usar operaciones destructivas en producción para pruebas.

## DNS de clientes

El DNS esperado en Intranet es:

```text
192.168.20.1
```

Windows:

```powershell
Get-DnsClientServerAddress -AddressFamily IPv4
nslookup w-ncc.asix3jyt.local
```

## Logs útiles

```bash
sudo journalctl -u nginx
sudo journalctl -u php8.1-fpm
sudo journalctl -u asix-monitor.service
sudo journalctl -u asix-monitor.timer
```

## FTP

El servicio real se controla con:

```bash
sudo systemctl stop inetd
sudo systemctl start inetd
```

No asumir `inetutils-inetd.service`: en F-NCC la unidad observada es `inetd.service`.

## Backups

El sistema de backups está todavía en desarrollo. No afirmar que existe recuperación automática hasta que se hayan completado scripts, timers, copia externa y pruebas de restauración.

## Recomendaciones

- ejecutar `nginx -t` antes de recargar NGINX;
- verificar UFW después de cambios;
- no guardar copias `.bak` dentro de `sites-enabled`;
- no versionar secretos;
- registrar cambios relevantes;
- conservar evidencia de pruebas.
