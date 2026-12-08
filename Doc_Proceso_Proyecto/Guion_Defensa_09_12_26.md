# Guion de defensa — 09/12/2026

## Objetivo

Demostrar la infraestructura de forma ordenada sin depender de explicaciones improvisadas.

## 1. Empezar por la arquitectura

Mostrar el esquema de [Arquitectura](../Doc_Administrador/Arquitectura.md).

Explicar:

```text
Intranet -> R-NCC -> DMZ
                    |
                    +-> W-NCC
                    +-> F-NCC

W-NCC -> backend privado -> B-NCC
```

Idea clave:

> B-NCC no está conectado directamente a R-NCC. Solo W-NCC accede a MySQL por la red backend.

## 2. R-NCC

Explicar que concentra:

- routing;
- firewall;
- DHCP;
- DNS;
- NAT;
- forwarding.

Mostrar si hace falta:

```bash
sudo ufw status numbered
sysctl net.ipv4.ip_forward
```

Destacar el forwarding de Intranet hacia W-NCC:443.

## 3. DNS + HTTPS

Desde Windows:

```powershell
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
```

Después abrir:

```text
https://w-ncc.asix3jyt.local
```

Explicar:

- CA interna;
- certificado para W-NCC;
- TLS 1.2/1.3;
- HTTP 80 redirige a HTTPS 443.

## 4. Aplicación

### Lector

Mostrar:

- login;
- listado;
- ausencia de acciones de escritura;
- protección HTTP 403 si procede.

### Admin

Mostrar:

- dashboard;
- equipamientos;
- CREATE/UPDATE/DELETE;
- monitorización;
- auditoría.

No enseñar contraseñas.

## 5. Base de datos

Explicar:

```text
W-NCC 192.168.30.1
        |
        v
B-NCC 192.168.30.10:3306
```

Datos:

```text
889 filas MySQL
~622 equipamientos únicos
```

Explicar la separación de cuentas:

- lector;
- CRUD administrativo.

## 6. Auditoría

Mostrar eventos:

```text
LOGIN_SUCCESS
LOGIN_FAILED
LOGOUT
CREATE
UPDATE
DELETE
```

En UPDATE enseñar el antes/después.

Idea clave:

> La aplicación no solo controla permisos; también deja trazabilidad de las acciones.

## 7. Monitorización

Mostrar la página de monitorización.

Explicar:

```text
check:       5 s
DOWN:        2 fallos
RECOVERED:   2 OK
heartbeat:   5 min
contexto:    5 antes / 5 después
```

Servicios:

- R-NCC DNS 53;
- W-NCC HTTPS 443;
- B-NCC MySQL 3306;
- F-NCC FTP 21;
- Windows;
- Linux.

## 8. Incidencia controlada opcional

Solo si toda la demo está estable.

En F-NCC:

```bash
sudo systemctl stop inetd
```

Esperar dos checks.

Debe verse:

```text
F-NCC ONLINE
FTP 21 NO DISPONIBLE
SERVICE_DOWN
```

Después:

```bash
sudo systemctl start inetd
```

Esperar dos OK y mostrar `RESOLVED`.

Si no se quiere asumir riesgo durante la defensa, enseñar una incidencia histórica ya registrada.

## 9. Email

Explicar que el correo se genera:

- al abrir una incidencia;
- al recuperarse.

No enseñar ni abrir el archivo de credenciales SMTP.

## 10. FTP

Mostrar:

```powershell
Test-NetConnection 192.168.10.20 -Port 21
```

Si se necesita, demostrar login/listado sin mostrar contraseña.

## 11. GitHub

Cerrar enseñando:

- README;
- arquitectura;
- documentación admin;
- documentación usuario;
- juego de pruebas;
- cronología por sprints.

## 12. Mensaje de cierre

Resumen recomendado:

> Hemos desplegado una infraestructura multicapa segmentada con servicios de red, aplicación web, base de datos aislada, control de roles, auditoría, HTTPS y monitorización automática con incidencias y alertas. La documentación y las pruebas están organizadas en GitHub para poder reproducir, mantener y justificar el despliegue.

## 13. Qué no afirmar

No afirmar que existe una función que no se pueda demostrar.

En el corte del 09/12 no se atribuye un sistema automatizado de backup/restauración.
