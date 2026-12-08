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

URL:

```text
https://w-ncc.asix3jyt.local
```

Redirección:

```bash
curl -I http://192.168.10.10
```

HTTPS local:

```bash
curl -k -I https://192.168.10.10
```

No copiar claves privadas a clientes.

## Monitorización

```text
Timer: asix-monitor.timer
Frecuencia: 5 s
```

```bash
systemctl status asix-monitor.timer --no-pager
sudo -u www-data php /var/www/html/bin/monitor-worker.php
```

Estado temporal:

```text
/var/lib/asix-monitor/state.json
```

No eliminarlo durante operación normal.

## Base de datos

Valores de referencia:

```text
889 filas
~622 equipamientos únicos
```

Las pruebas CRUD deben usar registros temporales y controlados.

## DNS de clientes

```text
192.168.20.1
```

Windows:

```powershell
Get-DnsClientServerAddress -AddressFamily IPv4
nslookup w-ncc.asix3jyt.local
```

## Logs

```bash
sudo journalctl -u nginx
sudo journalctl -u php8.1-fpm
sudo journalctl -u asix-monitor.service
sudo journalctl -u asix-monitor.timer
```

## FTP

Unidad real:

```text
inetd.service
```

```bash
sudo systemctl stop inetd
sudo systemctl start inetd
```

## Recomendaciones

- validar NGINX antes de recargar;
- revisar UFW tras cambios;
- no guardar backups de configuración dentro de `sites-enabled`;
- no versionar secretos;
- registrar cambios;
- conservar evidencias de pruebas;
- no realizar cambios destructivos durante una demostración.
