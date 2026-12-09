# Arquitectura de la infraestructura

## 1. Objetivo

La infraestructura de **P.0-ASIXc2A-G03** está segmentada para separar usuarios, servicios publicados y base de datos. El diseño utiliza tres redes del proyecto: **DMZ**, **Intranet** y **backend privado**.

## 2. Esquema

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

## 3. Principio clave

**B-NCC no tiene conexión directa con R-NCC.** La base de datos solo se comunica con W-NCC por `192.168.30.0/24`.

Esto reduce exposición y obliga a que el acceso a datos pase por la capa web.

> 📸 **EVIDENCIA PENDIENTE — Segmentación real y backend privado.**
>
> **Qué capturar:** configuración de interfaces de W-NCC (DMZ `192.168.10.10` y backend `192.168.30.1`) y B-NCC (`192.168.30.10`), preferiblemente desde IsardVDI o con la salida real de `ip -br -4 addr`. La prueba debe mostrar que **B-NCC no está conectado a R-NCC**.
>
> **Archivo previsto:** [`PT-001_Arquitectura_Backend.png`](../Doc_Proceso_Proyecto/Evidencias/Capturas/). **Estado:** pendiente de evidencia actual.


## 4. Redes

### DMZ — `192.168.10.0/24`

- R-NCC: `192.168.10.1`
- W-NCC: `192.168.10.10`
- F-NCC: `192.168.10.20`

Servicios publicados desde Intranet:

- W-NCC: HTTP 80 para redirección y HTTPS 443 como servicio web real.
- F-NCC: FTP 21.

### Intranet — `192.168.20.0/24`

- R-NCC: `192.168.20.1`
- Windows: `192.168.20.100`
- Linux: `192.168.20.20`

R-NCC actúa como gateway y DNS.

### Backend — `192.168.30.0/24`

- W-NCC: `192.168.30.1`
- B-NCC: `192.168.30.10`

No se enruta como una red de usuario.

## 5. Flujos autorizados principales

```text
Windows/Linux -> R-NCC -> W-NCC:443
Windows/Linux -> R-NCC -> F-NCC:21
W-NCC         -> B-NCC:3306
W-NCC         -> B-NCC:22
Windows       -> R-NCC:22 -> salto administrativo a DMZ
```

R-NCC mantiene reglas de forwarding específicas para los servicios autorizados.

## 6. DNS

Dominio interno:

```text
asix3jyt.local
```

Resoluciones principales:

```text
r-ncc.asix3jyt.local -> 192.168.20.1
w-ncc.asix3jyt.local -> 192.168.10.10
f-ncc.asix3jyt.local -> 192.168.10.20
```

Los clientes de Intranet utilizan `192.168.20.1` como resolver.

## 7. HTTPS

W-NCC utiliza una CA interna del proyecto y un certificado cuyo nombre principal es:

```text
w-ncc.asix3jyt.local
```

El certificado incluye SAN para el nombre DNS y la IP de W-NCC. NGINX acepta TLS 1.2 y TLS 1.3.

```text
HTTP :80 -> 301 -> HTTPS :443
```

La CA pública puede instalarse en los clientes de laboratorio. La **clave privada de la CA no se distribuye ni se publica**.

## 8. Monitorización

W-NCC también actúa como punto de supervisión de la infraestructura.

```text
W-NCC monitor-worker
   |
   +-- R-NCC DNS 53
   +-- W-NCC HTTPS 443
   +-- B-NCC MySQL 3306
   +-- F-NCC FTP 21
   +-- Windows ICMP
   +-- Linux ICMP
```

La supervisión se ejecuta mediante systemd cada 5 s y genera incidencias confirmadas tras dos fallos consecutivos. La recuperación también requiere dos comprobaciones correctas.

## 9. Seguridad por capas

- segmentación física/lógica de redes;
- UFW en nodos críticos;
- forwarding restringido;
- MySQL accesible solo desde W-NCC;
- autenticación y roles en aplicación;
- auditoría;
- HTTPS;
- secretos fuera del webroot;
- monitorización e incidencias.

## 10. Dependencias

| Componente | Depende de |
|---|---|
| Clientes | R-NCC para routing/DNS |
| W-NCC | R-NCC para acceso desde Intranet y B-NCC para datos |
| B-NCC | W-NCC como origen autorizado |
| F-NCC | R-NCC para acceso desde Intranet |
| Monitorización | W-NCC, conectividad y base de datos |

## 11. Estado

La arquitectura de red, el servicio web HTTPS, la base de datos, FTP y la monitorización están desplegados. El sistema de backups se encuentra todavía en fase de auditoría/diseño y no se considera finalizado.
