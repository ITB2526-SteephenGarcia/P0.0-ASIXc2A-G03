# W-NCC

## 1. Función

W-NCC es la capa web y de supervisión de la infraestructura.

Funciones desplegadas:

- NGINX;
- PHP 8.1 / PHP-FPM;
- aplicación web;
- acceso privado a MySQL;
- autenticación y sesiones;
- roles;
- CRUD;
- auditoría;
- monitorización;
- incidencias;
- alertas email;
- HTTPS.

## 2. Red

```text
DMZ:     192.168.10.10/24
Backend: 192.168.30.1/24
```

La interfaz backend conecta W-NCC exclusivamente con B-NCC.

## 3. Software

- Ubuntu 22.04.5 LTS
- NGINX 1.18
- PHP 8.1
- PHP-FPM
- PDO MySQL
- Composer
- PHPMailer
- systemd
- OpenSSL

Webroot:

```text
/var/www/html
```

Configuración sensible:

```text
/var/www/config
```

## 4. HTTPS

URL:

```text
https://w-ncc.asix3jyt.local/
```

Puertos:

```text
80/tcp  -> redirect 301
443/tcp -> aplicación HTTPS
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

Certificados:

```text
/etc/nginx/ssl/ca/
/etc/nginx/ssl/w-ncc/
```

Las claves privadas no se publican.

Validación:

```bash
sudo nginx -t
sudo ss -lntp | grep -E ':80|:443'
curl -I http://192.168.10.10
curl -k -I https://192.168.10.10
```

## 5. Firewall

W-NCC permite desde la Intranet:

```text
192.168.20.0/24 -> 80/tcp
192.168.20.0/24 -> 443/tcp
```

R-NCC realiza el forwarding correspondiente hacia W-NCC.

## 6. Aplicación

Rutas principales:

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

- `bchecker` — lector.
- `web_admin` — administrador.

Funciones de autorización:

```php
requireLogin()
requireAdmin()
isAdmin()
```

Las rutas administrativas devuelven HTTP 403 a usuarios sin permisos.

## 7. MySQL

Servidor:

```text
192.168.30.10:3306
```

Origen:

```text
192.168.30.1
```

Cuentas de aplicación:

- lectura;
- CRUD administrativo.

No se publican credenciales.

## 8. Datos

```text
889 filas MySQL
~622 register_id distintos
```

La interfaz utiliza paginación y una tabla compacta.

> 📸 **EVIDENCIA PENDIENTE — CRUD administrativo (PT-017/PT-018).**
>
> **Qué capturar:** vista de equipamientos iniciada con el rol administrador, mostrando las acciones disponibles y el resultado de una modificación sobre **un registro de prueba**. La captura debe demostrar funcionamiento, no solo el diseño de la página.
>
> **Archivo previsto:** `PT-018_CRUD_Admin.png`. **Estado:** pendiente de evidencia actual.


## 9. Auditoría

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

Los UPDATE pueden conservar el estado anterior y posterior. No se registran contraseñas ni hashes.

> 📸 **EVIDENCIA PENDIENTE — Auditoría de modificaciones (PT-026).**
>
> **Qué capturar:** pantalla `/audit/` mostrando un evento `UPDATE`, usuario y campos modificados con valor anterior/posterior. Utilizar un registro de prueba y evitar datos privados.
>
> **Archivo previsto:** `PT-026_Auditoria_Update.png`. **Estado:** pendiente de evidencia actual.


## 10. Monitorización

Archivos principales:

```text
/var/www/html/includes/monitor_engine.php
/var/www/html/includes/monitor_mail.php
/var/www/html/bin/monitor-worker.php
/var/www/html/api/status.php
/var/www/html/api/incidents.php
/var/www/html/api/monitor-history.php
/var/www/html/monitoring.php
```

Timer:

```text
asix-monitor.timer
```

Política:

```text
check:       5 s
DOWN:        2 fallos
RECOVERED:   2 OK
heartbeat:   5 min
contexto:    5 antes / 5 después
```

Servicios:

```text
R-NCC   DNS 53
W-NCC   HTTPS 443
B-NCC   MySQL 3306
F-NCC   FTP 21
Windows conectividad
Linux   conectividad
```

## 11. Incidencias

Tablas:

```text
monitoring_history
incidents
```

Tipos:

```text
MACHINE_DOWN
SERVICE_DOWN
```

Estados:

```text
OPEN
RESOLVED
```

El sistema calcula duración y puede alertar por email en alta y recuperación.

## 12. Panel admin

`web_admin` dispone de:

- auditoría;
- motor de monitorización;
- últimas muestras;
- incidencias;
- histórico técnico.

Las muestras nuevas se actualizan sin recargar la página.

## 13. Mantenimiento

```bash
sudo nginx -t
sudo systemctl status nginx
sudo systemctl status php8.1-fpm
systemctl status asix-monitor.timer --no-pager
systemctl list-timers --all | grep asix-monitor
sudo -u www-data php /var/www/html/bin/monitor-worker.php
sudo ss -lntp | grep -E ':80|:443'
```

## 14. Seguridad de ficheros

Los secretos permanecen fuera del repositorio.

Se identificó como hardening pendiente revisar permisos demasiado amplios en algún fichero sensible de `/var/www/config`; cualquier cambio debe mantener el acceso necesario para PHP-FPM.

## 15. Criterios de validación

- [x] NGINX
- [x] PHP-FPM
- [x] HTTPS 443
- [x] redirect 80→443
- [x] acceso privado a B-NCC
- [x] login/logout
- [x] roles
- [x] CRUD
- [x] HTTP 403
- [x] auditoría
- [x] monitorización
- [x] incidencias
- [x] alertas email
- [x] panel técnico admin
