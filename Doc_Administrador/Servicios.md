# Servicios de la infraestructura

## Resumen

| Servicio | Equipo | Puerto | Uso |
|---|---|---:|---|
| Routing/forwarding | R-NCC | — | Comunicación Intranet-DMZ |
| DHCP | R-NCC | 67/UDP | Configuración de clientes |
| DNS/BIND9 | R-NCC | 53 TCP/UDP | Resolución interna |
| NAT | R-NCC | — | Salida exterior |
| Firewall/UFW | R-NCC | — | Filtrado y forwarding |
| HTTP | W-NCC | 80/TCP | Redirección a HTTPS |
| HTTPS/NGINX | W-NCC | 443/TCP | Aplicación web |
| PHP-FPM | W-NCC | socket local | Ejecución PHP |
| SSH | W-NCC | 22/TCP | Administración |
| MySQL 8 | B-NCC | 3306/TCP | Base de datos |
| SSH | B-NCC | 22/TCP | Administración desde W-NCC |
| FTP/inetd | F-NCC | 21/TCP | Transferencia FTP |
| Monitor worker | W-NCC | — | Supervisión cada 5 s |
| SMTP saliente | W-NCC | 587/TCP | Alertas email mediante STARTTLS |

## R-NCC

R-NCC ofrece routing, DHCP, DNS, NAT y firewall.

Comprobaciones:

```bash
sysctl net.ipv4.ip_forward
sudo systemctl status isc-dhcp-server
sudo systemctl status bind9
sudo ufw status numbered
sudo iptables -t nat -L POSTROUTING -n -v
```

## DNS

Zona:

```text
asix3jyt.local
```

Los clientes usan:

```text
192.168.20.1
```

## W-NCC

Servicio web principal:

```text
https://w-ncc.asix3jyt.local
```

HTTP 80 responde con redirección 301 a HTTPS 443.

Pruebas:

```bash
curl -I http://192.168.10.10
curl -k -I https://192.168.10.10
sudo nginx -t
```

Desde Windows:

```powershell
Test-NetConnection 192.168.10.10 -Port 443
```

## MySQL

```text
B-NCC 192.168.30.10:3306
```

El origen autorizado de aplicación es W-NCC backend `192.168.30.1`.

## FTP

```text
F-NCC 192.168.10.20:21
```

El listener está gestionado por `inetd.service`.

Comprobación:

```bash
sudo systemctl status inetd
sudo ss -lntp | grep :21
```

## Monitorización

W-NCC supervisa:

```text
R-NCC   DNS 53
W-NCC   HTTPS 443
B-NCC   MySQL 3306
F-NCC   FTP 21
Windows ICMP
Linux   ICMP
```

El timer ejecuta el worker aproximadamente cada 5 s. Se usan dos comprobaciones consecutivas para confirmar caída y recuperación.

## SMTP

PHPMailer utiliza SMTP autenticado con STARTTLS para notificaciones. Las credenciales y App Password permanecen fuera del repositorio.

El correo solo se utiliza en eventos relevantes, no en cada check.

## Dependencias

| Servicio | Dependencia |
|---|---|
| HTTPS | NGINX + certificado + PHP-FPM |
| Aplicación | PHP-FPM + B-NCC |
| MySQL | red backend |
| FTP | inetd |
| DNS cliente | R-NCC |
| Monitorización | W-NCC + conectividad + BD |
| Email | conectividad exterior + SMTP |

## Criterio operativo

Un servicio se considera disponible si el equipo está alcanzable y el puerto configurado responde. En el caso de la web, el servicio monitorizado actualmente es **HTTPS 443**, no HTTP 80.
