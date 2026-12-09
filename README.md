# P.0-ASIXc2A-G03

## Despliegue de infraestructura para una aplicación multicapa

Proyecto del equipo **ASIXc2A-G03**, desplegado sobre **IsardVDI**. El repositorio reúne la arquitectura, configuración sanitizada, documentación de administrador y usuario, seguimiento del proyecto y juego de pruebas.

> **Corte de presentación: 09/12/2026.** Este estado describe únicamente funcionalidades desplegadas y validadas. No se atribuyen capacidades que no estén terminadas.

---

## Presentación al tutor — 09/12/2026

- [Checklist previo a la demo](./Doc_Proceso_Proyecto/Checklist_Demo_09_12_26.md)
- [Estado de entrega](./Doc_Proceso_Proyecto/Estado_Actual.md)

---

## 1. Estado del proyecto

La infraestructura principal está desplegada:

- **R-NCC** — routing, firewall, NAT, DHCP y DNS.
- **W-NCC** — NGINX, PHP 8.1/PHP-FPM, aplicación web, auditoría, monitorización y HTTPS.
- **B-NCC** — MySQL 8 en red backend privada.
- **F-NCC** — servicio FTP sobre `inetd`.
- **Windows** — cliente de Intranet validado.
- **Linux** — cliente de Intranet integrado y monitorizado.
- **Aplicación web** — login, sesiones, roles, CRUD y protección de rutas.
- **Auditoría** — login, logout y CRUD.
- **Monitorización** — checks automáticos, incidencias, histórico y alertas.
- **HTTPS** — CA interna, TLS 1.2/1.3 y redirección HTTP→HTTPS.
- **Email de alertas** — envío únicamente en alta y recuperación de incidencias.

---

## 2. Arquitectura final

```text
                               Red exterior
                                    |
                                  R-NCC
                    Router / Firewall / NAT / DNS / DHCP
                        /                       \
                       /                         \
            DMZ 192.168.10.0/24        Intranet 192.168.20.0/24
                 |                              |
        +--------+--------+              +------+------+
        |                 |              |             |
      W-NCC             F-NCC         Windows         Linux
   192.168.10.10     192.168.10.20  192.168.20.100  192.168.20.20
        |
        | 192.168.30.1
        |
   Backend 192.168.30.0/24
        |
      B-NCC
   192.168.30.10
```

**B-NCC no está conectado directamente a R-NCC.** La base de datos solo es accesible desde W-NCC por la red backend privada.

---

## 3. Inventario

| Elemento | Dirección | Función |
|---|---|---|
| R-NCC DMZ | 192.168.10.1 | Gateway DMZ |
| R-NCC Intranet | 192.168.20.1 | Gateway, DHCP y DNS |
| W-NCC DMZ | 192.168.10.10 | HTTPS, PHP y monitorización |
| W-NCC backend | 192.168.30.1 | Acceso privado a MySQL |
| B-NCC | 192.168.30.10 | MySQL 8 |
| F-NCC | 192.168.10.20 | FTP 21/TCP |
| Windows | 192.168.20.100 | Cliente Intranet |
| Linux | 192.168.20.20 | Cliente Intranet |

---

## 4. DNS interno

Zona:

```text
asix3jyt.local
```

Registros principales:

```text
r-ncc.asix3jyt.local -> 192.168.20.1
w-ncc.asix3jyt.local -> 192.168.10.10
f-ncc.asix3jyt.local -> 192.168.10.20
```

Los clientes de Intranet deben utilizar:

```text
DNS: 192.168.20.1
```

---

## 5. Aplicación web y HTTPS

URL oficial:

```text
https://w-ncc.asix3jyt.local/
```

Flujo:

```text
HTTP :80
   |
   | 301
   v
HTTPS :443
   |
   v
NGINX -> PHP-FPM -> aplicación
```

TLS permitido:

```text
TLS 1.2
TLS 1.3
```

CA interna:

```text
ASIX G03 Internal CA
```

Las claves privadas y credenciales no se almacenan en GitHub.

---

## 6. Aplicación

Funciones implementadas:

- autenticación;
- sesiones;
- roles;
- dashboard;
- listado paginado;
- CREATE;
- READ;
- UPDATE;
- DELETE;
- HTTP 403 para rutas administrativas;
- auditoría;
- monitorización;
- histórico de incidencias.

Datos:

```text
889 filas MySQL
~622 register_id distintos
```

---

## 7. Roles

### `bchecker` — lector

Puede consultar información.

No puede:

- crear;
- editar;
- eliminar;
- acceder a funciones administrativas.

### `web_admin` — administrador

Puede:

- consultar;
- crear;
- editar;
- eliminar;
- consultar auditoría;
- consultar la vista técnica avanzada de monitorización.

---

## 8. MySQL y aislamiento

B-NCC:

```text
192.168.30.10:3306
```

Origen de aplicación autorizado:

```text
W-NCC backend -> 192.168.30.1
```

Privilegios:

- `bchecker`: lectura.
- `web_admin`: SELECT, INSERT, UPDATE, DELETE.

Los clientes de Intranet no acceden directamente a B-NCC.

---

## 9. Auditoría

Eventos principales registrados:

```text
LOGIN_SUCCESS
LOGIN_FAILED
LOGOUT
CREATE
UPDATE
DELETE
```

Las modificaciones pueden conservar estado anterior/posterior. No se registran contraseñas ni hashes.

---

## 10. Monitorización

La supervisión se ejecuta en W-NCC mediante systemd, independientemente del navegador.

| Parámetro | Configuración |
|---|---|
| Check | cada 5 s |
| DOWN | 2 fallos consecutivos |
| RECOVERED | 2 comprobaciones correctas |
| Heartbeat | cada 5 min |
| Contexto | 5 muestras antes + 5 después |
| Email | solo alta y recuperación |

Servicios:

| Equipo | Comprobación |
|---|---|
| R-NCC | DNS 53 |
| W-NCC | HTTPS 443 |
| B-NCC | MySQL 3306 |
| F-NCC | FTP 21 |
| Windows | conectividad |
| Linux | conectividad |

El sistema diferencia entre **máquina caída** y **servicio caído** y gestiona incidencias `OPEN` / `RESOLVED`.

---

## 11. Seguridad aplicada

- DMZ, Intranet y backend separados.
- B-NCC aislado.
- UFW.
- Forwarding explícito en R-NCC.
- MySQL restringido a W-NCC.
- HTTPS.
- TLS 1.2/1.3.
- Roles de aplicación.
- Privilegios MySQL diferenciados.
- Secretos fuera del webroot.
- Auditoría.
- Monitorización continua.
- Claves privadas fuera del repositorio.

---

## 12. Pruebas destacadas

Se han diseñado casos para:

- interfaces y routing;
- DHCP;
- DNS;
- NAT;
- firewall;
- HTTPS;
- TLS;
- login y roles;
- CRUD;
- MySQL;
- FTP;
- cliente Linux;
- auditoría;
- monitorización;
- caída de servicio;
- recuperación;
- email;
- histórico.

Consultar [Juego de pruebas](./Doc_Proceso_Proyecto/Juego_de_Pruebas.md).

---

## 13. Estructura del repositorio

```text
Config/                 Configuraciones sanitizadas
Doc_Administrador/      Operación técnica
Doc_Proceso_Proyecto/   Evolución, planificación y pruebas
Doc_Usuario/            Manuales de usuario
Scripts/                Comprobaciones auxiliares
README.md
```

---

## 14. Documentos clave

- [Arquitectura](./Doc_Administrador/Arquitectura.md)
- [Instalación](./Doc_Administrador/Instalacion.md)
- [W-NCC](./Doc_Administrador/W-NCC.md)
- [HTTPS y TLS](./Doc_Administrador/HTTPS-TLS.md)
- [Monitorización](./Doc_Administrador/Monitorizacion.md)
- [Incidencias](./Doc_Administrador/Incidencias.md)
- [Seguridad y firewall](./Doc_Administrador/Seguridad-Firewall.md)
- [Servicios](./Doc_Administrador/Servicios.md)
- [Estado de entrega 09/12](./Doc_Proceso_Proyecto/Estado_Actual.md)
- [Juego de pruebas](./Doc_Proceso_Proyecto/Juego_de_Pruebas.md)
- [Evidencias de pruebas (índice y capturas)](./Doc_Proceso_Proyecto/Evidencias/README.md)
- [Riesgos inherentes y prevención](./Doc_Proceso_Proyecto/Planificacion_Recursos_Riesgos.md#9-riesgos-inherentes-prevencion-y-medios-necesarios)
- [Checklist de demo 09/12](./Doc_Proceso_Proyecto/Checklist_Demo_09_12_26.md)
- [Manual de uso](./Doc_Usuario/Manual_Uso.md)

---

## 15. Seguridad del repositorio

No se publican:

- contraseñas;
- App Passwords SMTP;
- credenciales MySQL;
- claves privadas TLS/CA;
- claves SSH privadas;
- dumps reales;
- tokens.

---

## 16. Estado resumido

- [x] Arquitectura y segmentación
- [x] Routing y forwarding
- [x] DHCP
- [x] DNS
- [x] NAT
- [x] Firewall
- [x] W-NCC / NGINX / PHP-FPM
- [x] HTTPS
- [x] B-NCC / MySQL
- [x] F-NCC / FTP
- [x] Cliente Windows
- [x] Cliente Linux
- [x] Login y sesiones
- [x] Roles
- [x] CRUD
- [x] Auditoría
- [x] Monitorización automática
- [x] Incidencias y recuperación
- [x] Alertas email
- [x] Documentación técnica
- [x] Documentación de usuario
- [x] Juego de pruebas definido

### Fuera del corte funcional presentado

No se atribuye en este estado un sistema de backup/restauración automatizado. Si se completa posteriormente, se documentará como ampliación independiente.

---

## 17. Autores

**Taylor Uriña** y **Steephen Garcia** — ASIXc2A-G03.
