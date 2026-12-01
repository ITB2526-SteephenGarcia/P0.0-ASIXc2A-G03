# P.0-ASIXc2A-G03

## Despliegue de infraestructura para una aplicación multicapa

Repositorio del proyecto **ASIXc2A-G03**, desplegado sobre IsardVDI. Recoge arquitectura, configuración, pruebas, documentación de usuario y administrador y seguimiento del proyecto.

## Estado actual

La infraestructura principal está desplegada y operativa:

- **R-NCC**: routing, firewall, NAT, DHCP y DNS.
- **W-NCC**: NGINX, PHP 8.1/PHP-FPM, aplicación web, auditoría y monitorización.
- **B-NCC**: MySQL 8 en red backend privada.
- **F-NCC**: FTP sobre inetd.
- **Windows** y **Linux**: clientes de Intranet.
- **HTTPS** activo en W-NCC mediante CA interna.
- **Monitorización automática** con detección y recuperación de incidencias.
- **Alertas por email** para incidencias y recuperaciones.
- **Backups**: actualmente en fase de auditoría y diseño; todavía no se presentan como desplegados.

## Arquitectura

```text
                               Red exterior
                                    |
                                  R-NCC
                         Router / Firewall / NAT
                          /                   \
                         /                     \
            DMZ 192.168.10.0/24       Intranet 192.168.20.0/24
               |                              |
       +-------+-------+               +------+------+
       |               |               |             |
     W-NCC           F-NCC          Windows         Linux
  192.168.10.10   192.168.10.20  192.168.20.100  192.168.20.20
       |
       | 192.168.30.1
       |
     Backend 192.168.30.0/24
       |
     B-NCC
  192.168.30.10
```

**B-NCC no está conectado directamente a R-NCC.** Solo W-NCC accede a B-NCC a través de la red backend privada.

## Redes e inventario

| Elemento | Dirección | Función |
|---|---|---|
| R-NCC DMZ | 192.168.10.1 | Gateway DMZ |
| R-NCC Intranet | 192.168.20.1 | Gateway, DHCP y DNS de clientes |
| W-NCC DMZ | 192.168.10.10 | Web / monitorización |
| W-NCC backend | 192.168.30.1 | Acceso privado a MySQL |
| B-NCC | 192.168.30.10 | MySQL 8 |
| F-NCC | 192.168.10.20 | FTP 21/TCP |
| Windows | 192.168.20.100 | Cliente Intranet |
| Linux | 192.168.20.20 | Cliente Intranet |

## DNS interno

Zona utilizada:

```text
asix3jyt.local
```

Registros principales:

```text
r-ncc.asix3jyt.local -> 192.168.20.1
w-ncc.asix3jyt.local -> 192.168.10.10
f-ncc.asix3jyt.local -> 192.168.10.20
```

Los clientes de Intranet deben utilizar **192.168.20.1** como DNS.

## Acceso web y HTTPS

La aplicación se utiliza mediante:

```text
https://w-ncc.asix3jyt.local/
```

El puerto 80 permanece abierto únicamente para redirigir:

```text
HTTP :80 -> 301 -> HTTPS :443
```

Se utiliza una CA interna del proyecto:

```text
ASIX G03 Internal CA
```

La clave privada de la CA y las credenciales de servicios **no se almacenan en GitHub**.

## Aplicación web

Funciones implementadas:

- login y logout;
- sesiones PHP;
- roles `lector` y `admin`;
- listado paginado de equipamientos;
- CRUD administrativo;
- protección de rutas con HTTP 403;
- auditoría de login, logout y CRUD;
- panel de monitorización;
- histórico de incidencias y muestras técnicas.

Datos principales:

- **889 filas MySQL**;
- aproximadamente **622 `register_id` distintos** mostrados como equipamientos únicos;
- backend MySQL en `192.168.30.10:3306`.

## Roles

### `bchecker` — lector

Puede consultar información, pero no crear, modificar ni eliminar.

### `web_admin` — administrador

Puede consultar y ejecutar CREATE, UPDATE y DELETE. También dispone de acceso a la auditoría y a la vista técnica avanzada de monitorización.

## Auditoría

La aplicación registra eventos relevantes en `audit_log`, entre ellos:

- `LOGIN_SUCCESS`;
- `LOGIN_FAILED`;
- `LOGOUT`;
- `CREATE`;
- `UPDATE`;
- `DELETE`.

No se registran contraseñas ni hashes. Las modificaciones pueden conservar datos anteriores y posteriores para facilitar la trazabilidad.

## Monitorización

W-NCC ejecuta un worker independiente del navegador mediante systemd.

Política actual:

| Parámetro | Valor |
|---|---:|
| Comprobación | cada 5 s |
| Confirmación DOWN | 2 fallos consecutivos |
| Confirmación RECOVERED | 2 comprobaciones correctas |
| Heartbeat persistente | cada 5 min |
| Contexto de incidencia | 5 muestras antes + 5 después |
| Email | solo alta y recuperación de incidencia |

Servicios comprobados:

| Equipo | Comprobación |
|---|---|
| R-NCC | DNS 53 |
| W-NCC | HTTPS 443 |
| B-NCC | MySQL 3306 |
| F-NCC | FTP 21 |
| Windows | conectividad |
| Linux | conectividad |

El panel diferencia entre **máquina caída** y **servicio caído** y gestiona estados `OPEN` y `RESOLVED`.

Más información: [Monitorización](./Doc_Administrador/Monitorizacion.md).

## Seguridad

Medidas aplicadas:

- segmentación DMZ / Intranet / backend;
- B-NCC aislado de R-NCC;
- UFW;
- forwarding explícito en R-NCC;
- MySQL restringido a W-NCC;
- HTTPS con TLS 1.2/1.3;
- roles de aplicación;
- privilegios MySQL diferenciados;
- secretos fuera del webroot;
- auditoría de operaciones;
- CA y claves privadas excluidas del repositorio.

## Backups y recuperación

El sistema de backups **no se marca todavía como completado**. La fase actual es la auditoría de las máquinas y el diseño de política. El objetivo acordado incluye:

- backups selectivos, no imágenes completas indiscriminadas;
- SHA256;
- validación de compresión;
- retención;
- systemd timers;
- copia fuera de la máquina original por SSH/rsync;
- restauraciones en entornos de prueba;
- secretos separados y cifrados;
- `/var/lib/asix-backup/status.json` para futura integración web.

## Estructura del repositorio

```text
Config/                 Configuraciones sanitizadas
Doc_Administrador/      Arquitectura, servicios, seguridad y operación
Doc_Proceso_Proyecto/   Sprints, planificación y pruebas
Doc_Usuario/            Manuales para usuarios
Scripts/                Comprobaciones y automatizaciones publicables
README.md
```

## Documentos clave

- [Arquitectura](./Doc_Administrador/Arquitectura.md)
- [W-NCC](./Doc_Administrador/W-NCC.md)
- [Monitorización](./Doc_Administrador/Monitorizacion.md)
- [HTTPS y TLS](./Doc_Administrador/HTTPS-TLS.md)
- [Seguridad y firewall](./Doc_Administrador/Seguridad-Firewall.md)
- [Servicios](./Doc_Administrador/Servicios.md)
- [Incidencias](./Doc_Administrador/Incidencias.md)
- [Juego de pruebas](./Doc_Proceso_Proyecto/Juego_de_Pruebas.md)
- [Manual de uso](./Doc_Usuario/Manual_Uso.md)

## Seguridad del repositorio

No se deben publicar:

- contraseñas;
- App Passwords SMTP;
- claves privadas TLS/CA;
- claves SSH privadas;
- dumps SQL reales con datos sensibles;
- archivos de configuración con credenciales;
- tokens.

Los archivos de ejemplo deben utilizar placeholders.

## Estado resumido

- [x] Arquitectura de red
- [x] Routing y forwarding
- [x] DHCP
- [x] DNS
- [x] NAT
- [x] Firewall
- [x] W-NCC / PHP / NGINX
- [x] HTTPS
- [x] B-NCC / MySQL
- [x] F-NCC / FTP
- [x] Aplicación web
- [x] Login y roles
- [x] CRUD
- [x] Auditoría
- [x] Monitorización automática
- [x] Incidencias y alertas email
- [x] Cliente Windows
- [x] Cliente Linux configurado en Intranet
- [ ] Sistema de backups y restauración — en desarrollo
- [ ] Consolidación final de evidencias de la rúbrica

## Autores

Proyecto del equipo **ASIXc2A-G03** — Taylor Uriña y Steephen Garcia.
