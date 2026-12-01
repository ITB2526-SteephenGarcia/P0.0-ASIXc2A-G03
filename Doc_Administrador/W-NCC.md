# W-NCC

## 1. Función

W-NCC es la capa web y de supervisión de la infraestructura.

Funciones actuales:

- NGINX;
- PHP 8.1 / PHP-FPM;
- aplicación web;
- acceso privado a MySQL;
- autenticación y sesiones;
- roles;
- CRUD;
- auditoría;
- monitorización;
- gestión de incidencias;
- alertas por email;
- HTTPS.

## 2. Red

Interfaces de proyecto:

```text
DMZ:     192.168.10.10/24
Backend: 192.168.30.1/24
```

La red backend conecta únicamente W-NCC y B-NCC.

Durante la auditoría se observaron además interfaces de gestión de IsardVDI; no forman parte del direccionamiento funcional del proyecto y no deben confundirse con DMZ/backend.

## 3. Software

- Ubuntu 22.04.5 LTS
- NGINX 1.18
- PHP 8.1
- PHP-FPM
- PDO MySQL
- Composer
- PHPMailer
- systemd

Webroot:

```text
/var/www/html
```

Configuración sensible:

```text
/var/www/config
```

Dependencias Composer:

```text
/var/www/vendor
```

## 4. HTTPS

URL oficial de la aplicación:

```text
https://w-ncc.asix3jyt.local/
```

HTTP 80 solo realiza redirección 301 a HTTPS.

Puertos:

```text
80/tcp  -> redirect
443/tcp -> aplicación
```

Protocolos TLS habilitados:

```text
TLSv1.2
TLSv1.3
```

CA interna:

```text
ASIX G03 Internal CA
```

Rutas locales de certificados:

```text
/etc/nginx/ssl/ca/
/etc/nginx/ssl/w-ncc/
```

**No deben publicarse las claves privadas**.

Validaciones:

```bash
sudo nginx -t
sudo ss -lntp | grep -E ':80|:443'
curl -I http://192.168.10.10
curl -k -I https://192.168.10.10
```

## 5. Firewall

W-NCC permite desde Intranet:

```text
192.168.20.0/24 -> 80/tcp
192.168.20.0/24 -> 443/tcp
```

SSH administrativo se limita al origen definido en la arquitectura.

R-NCC contiene además reglas de forwarding hacia W-NCC:80 y W-NCC:443.

## 6. Aplicación

La aplicación incluye:

```text
/dashboard.php
/equipaments/
/monitoring.php
/audit/
/api/
```

Autenticación:

- `bchecker`: lector.
- `web_admin`: administrador.

Funciones de control:

```php
requireLogin()
requireAdmin()
isAdmin()
```

Las rutas administrativas devuelven HTTP 403 a usuarios sin privilegios.

## 7. Base de datos

B-NCC:

```text
192.168.30.10:3306
```

Origen de W-NCC:

```text
192.168.30.1
```

Conexiones:

- `database.php` usa una cuenta de lectura.
- `database_admin.php` usa una cuenta con SELECT/INSERT/UPDATE/DELETE.

No se publican credenciales.

## 8. Datos

La tabla principal contiene 889 filas. La aplicación trabaja con aproximadamente 622 `register_id` distintos para la vista de equipamientos.

La tabla visible usa paginación y una selección compacta de columnas.

## 9. Auditoría

Tabla:

```text
audit_log
```

Eventos principales:

- LOGIN_SUCCESS
- LOGIN_FAILED
- LOGOUT
- CREATE
- UPDATE
- DELETE

Los UPDATE pueden conservar JSON antes/después para mostrar campos modificados.

Los intentos de login fallidos registran usuario intentado, IP y estado, pero **nunca contraseña ni hash**.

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

Frecuencia:

```text
5 segundos
```

Política:

- 2 fallos consecutivos para confirmar DOWN;
- 2 éxitos consecutivos para confirmar RECOVERED;
- heartbeat persistente cada 5 min;
- buffer de 5 muestras anteriores;
- 5 muestras posteriores al evento.

Servicios:

```text
R-NCC   DNS 53
W-NCC   HTTPS 443
B-NCC   MySQL 3306
F-NCC   FTP 21
Windows conectividad
Linux   conectividad
```

## 11. Incidencias y alertas

Tablas:

```text
monitoring_history
incidents
```

Tipos principales:

```text
MACHINE_DOWN
SERVICE_DOWN
```

Estados:

```text
OPEN
RESOLVED
```

Cuando se crea una incidencia se puede enviar email a los administradores. Al recuperarse, se envía un segundo mensaje con la duración. El fallo de SMTP no debe detener el monitor.

## 12. Panel web

El panel de monitorización actualiza automáticamente:

- tarjetas de máquinas;
- latencia;
- disponibilidad del servicio;
- incidencias;
- histórico técnico reciente.

El administrador ve además el motor de monitorización y las últimas muestras. Las nuevas muestras aparecen dinámicamente sin recargar la página.

## 13. Mantenimiento

Comandos útiles:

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

Los secretos deben permanecer fuera del repositorio. La auditoría de backups detectó además que los permisos de algunos ficheros de `/var/www/config` requieren revisión de hardening. La corrección debe ejecutarse de forma controlada y documentada para no romper PHP-FPM.

## 15. Backups

W-NCC ya fue auditado para el futuro sistema de backups, pero el backup automático todavía no se considera desplegado.

Elementos previstos:

- `/var/www/html`;
- configuración NGINX;
- PHP 8.1;
- unidades systemd del monitor;
- Composer metadata;
- configuración sensible separada y cifrada.

`vendor` se considera reconstruible mediante Composer.

## 16. Criterios de validación

- [x] NGINX operativo
- [x] PHP-FPM operativo
- [x] HTTPS 443 operativo
- [x] HTTP redirige a HTTPS
- [x] acceso a B-NCC por backend
- [x] login y sesiones
- [x] roles
- [x] CRUD
- [x] auditoría
- [x] monitorización automática
- [x] alertas de incidencia
- [x] panel técnico admin
- [ ] backup/restauración automatizados
