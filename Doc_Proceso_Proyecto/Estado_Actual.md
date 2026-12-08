# Estado de entrega — 09/12/2026

## Objetivo del corte

Este documento resume lo que el equipo puede presentar y demostrar al tutor a fecha **09/12/2026**.

No se atribuyen funcionalidades que no estén terminadas.

## Infraestructura

- [x] DMZ `192.168.10.0/24`
- [x] Intranet `192.168.20.0/24`
- [x] Backend `192.168.30.0/24`
- [x] R-NCC
- [x] W-NCC
- [x] B-NCC
- [x] F-NCC
- [x] Windows
- [x] Linux

## Servicios de red

- [x] routing
- [x] IPv4 forwarding
- [x] DHCP
- [x] DNS
- [x] NAT
- [x] UFW
- [x] forwarding Intranet→DMZ
- [x] FTP
- [x] MySQL
- [x] SSH administrativo

## Web

```text
https://w-ncc.asix3jyt.local/
```

- [x] NGINX
- [x] PHP 8.1/PHP-FPM
- [x] HTTP→HTTPS
- [x] TLS 1.2/1.3
- [x] CA interna
- [x] certificado aceptado por Windows/Firefox

## Aplicación

- [x] login
- [x] logout
- [x] sesiones
- [x] lector
- [x] administrador
- [x] HTTP 403
- [x] listado
- [x] paginación
- [x] CREATE
- [x] READ
- [x] UPDATE
- [x] DELETE

Datos:

```text
889 filas MySQL
~622 equipamientos únicos
```

## Seguridad

- [x] backend privado
- [x] B-NCC sin conexión directa a R-NCC
- [x] MySQL limitado a W-NCC
- [x] privilegios separados
- [x] UFW
- [x] HTTPS
- [x] secretos fuera del repositorio
- [x] contraseñas web con hash
- [x] rutas administrativas protegidas

## Auditoría

- [x] LOGIN_SUCCESS
- [x] LOGIN_FAILED
- [x] LOGOUT
- [x] CREATE
- [x] UPDATE
- [x] DELETE
- [x] comparación antes/después en modificaciones

## Monitorización

```text
check:       5 s
DOWN:        2 fallos
RECOVERED:   2 OK
heartbeat:   5 min
contexto:    5 antes / 5 después
```

- [x] R-NCC DNS 53
- [x] W-NCC HTTPS 443
- [x] B-NCC MySQL 3306
- [x] F-NCC FTP 21
- [x] Windows
- [x] Linux
- [x] MACHINE_DOWN
- [x] SERVICE_DOWN
- [x] OPEN/RESOLVED
- [x] histórico técnico
- [x] panel admin
- [x] actualización web automática
- [x] alertas email

## Pruebas demostrables

Entre las pruebas realizadas o preparadas para evidencia:

- DNS interno;
- acceso HTTPS;
- forwarding 443;
- MySQL W-NCC→B-NCC;
- rechazo de accesos no autorizados;
- FTP;
- roles;
- CRUD;
- HTTP 403;
- caída controlada de FTP;
- detección SERVICE_DOWN;
- recuperación automática;
- email de incidencia;
- email de recuperación;
- histórico de monitorización.

## Documentación

- [x] documentación de administrador
- [x] documentación de usuario
- [x] arquitectura
- [x] servicios
- [x] seguridad
- [x] incidencias
- [x] mantenimiento
- [x] HTTPS/TLS
- [x] monitorización
- [x] planificación
- [x] riesgos
- [x] juego de pruebas
- [x] cronología por sprints

## Limitación del corte

El sistema automatizado de backup/restauración no forma parte de las funcionalidades que se atribuyen en este corte. Si se finaliza posteriormente, se incorporará con sus propias pruebas y documentación.

## Siguiente trabajo académico

- recopilar capturas/evidencias definitivas;
- contrastar la rúbrica criterio por criterio;
- preparar la defensa.
