# Juego de pruebas — P.0-ASIXc2A-G03

**Equipo:** ASIXc2A-G03 · **Integrantes:** Taylor Uriña y Steephen Garcia  
**Entorno:** IsardVDI · **Revisión:** 01/12/2026

## Objetivo

Validar red, servicios, aplicación, seguridad, auditoría, HTTPS y monitorización. Un resultado esperado no equivale a una prueba ejecutada: la evidencia real debe conservarse aparte y no incluir secretos.

## Arquitectura

| Elemento | Dirección / función |
|---|---|
| R-NCC Intranet | 192.168.20.1 |
| R-NCC DMZ | 192.168.10.1 |
| W-NCC DMZ | 192.168.10.10 |
| W-NCC Backend | 192.168.30.1 |
| B-NCC | 192.168.30.10 |
| F-NCC | 192.168.10.20 |
| Windows | 192.168.20.100 |
| Linux | 192.168.20.20 |
| DNS | asix3jyt.local |
| Web | HTTPS 443 |
| MySQL | 3306 |
| FTP | 21 |

## Casos

| ID | Área | Procedimiento resumido | Resultado esperado |
|---|---|---|---|
| PT-001 | R-NCC interfaces | `ip a` | 192.168.20.1 y 192.168.10.1 |
| PT-002 | Routing | `ip route` | rutas conectadas correctas |
| PT-003 | Forwarding | `sysctl net.ipv4.ip_forward` | valor 1 |
| PT-004 | DHCP | estado de `isc-dhcp-server` | active/enabled |
| PT-005 | DHCP Windows | renovar y `ipconfig /all` | Intranet + GW/DNS 192.168.20.1 |
| PT-006 | DNS | estado BIND9 | active/enabled |
| PT-007 | DNS cliente | `nslookup w-ncc.asix3jyt.local` | 192.168.10.10 |
| PT-008 | NAT | tráfico exterior + contadores | MASQUERADE aumenta |
| PT-009 | Firewall | `ufw status numbered` | reglas coherentes |
| PT-010 | MySQL negativa | origen no autorizado a 3306 | conexión rechazada |
| PT-011 | W-NCC servicios | NGINX/PHP-FPM | activos |
| PT-012 | HTTP→HTTPS | abrir `http://w-ncc...` | redirect 301 a HTTPS |
| PT-013 | HTTPS | abrir `https://w-ncc...` | login sin aviso en cliente confiado |
| PT-014 | TLS | revisar NGINX | TLS 1.2/1.3 |
| PT-015 | Lector | login y listado | consulta sin CRUD |
| PT-016 | Permisos | URL admin con lector | HTTP 403 |
| PT-017 | Admin | login | CRUD visible |
| PT-018 | CRUD | crear/editar/eliminar temporal | ciclo completo |
| PT-019 | Logout | cerrar sesión | ruta protegida exige login |
| PT-020 | MySQL integración | W-NCC→B-NCC | conexión y 889 filas |
| PT-021 | MySQL listener | `ss` en B-NCC | 192.168.30.10:3306 |
| PT-022 | FTP puerto | Windows→F-NCC:21 | conexión cuando servicio activo |
| PT-023 | FTP transferencia | `ls/get/put` | operaciones correctas |
| PT-024 | Linux | red/DNS/HTTPS/FTP | acceso autorizado |
| PT-025 | Auditoría login | login correcto/incorrecto | eventos en `audit_log` |
| PT-026 | Auditoría CRUD | UPDATE temporal | before/after y cambios |
| PT-027 | Monitor timer | `systemctl status asix-monitor.timer` | activo, ciclo 5 s |
| PT-028 | SERVICE_DOWN | detener `inetd` en F-NCC | F-NCC ONLINE + FTP no disponible |
| PT-029 | Incidencia | mantener FTP caído 2 checks | OPEN + alerta |
| PT-030 | Recuperación | iniciar `inetd` | RESOLVED tras 2 OK |
| PT-031 | Email | caída y recuperación controladas | email solo en transiciones |
| PT-032 | Histórico | observar panel admin | heartbeat/contexto, no cada check indefinidamente |
| PT-033 | HTTPS monitor | panel | W-NCC HTTPS (443) disponible |
| PT-034 | DNS Windows | resolver con 192.168.20.1 | W-NCC→192.168.10.10 |

## Prueba controlada de monitorización

Para FTP:

```bash
sudo systemctl stop inetd
sudo ss -lntp | grep :21
```

Esperar dos comprobaciones. Después:

```bash
sudo systemctl start inetd
```

La prueba debe comprobar diferencia entre máquina y servicio, creación de incidencia y recuperación.

## Evidencias

No publicar:

- passwords;
- App Password SMTP;
- claves privadas;
- dumps reales;
- hashes sensibles.

Nombrar evidencias por ID, por ejemplo:

```text
PT-013_HTTPS-candado.png
PT-016_Lector-403.png
PT-028_FTP-service-down.png
PT-030_FTP-recovered.png
PT-033_Monitor-HTTPS443.png
```

## Criterios de aceptación

1. Resultado real coincide con esperado.
2. Existe captura/log identificable.
3. Los fallos se relacionan con una incidencia o corrección.
4. Las pruebas destructivas usan datos temporales.
5. No se exponen secretos.
6. Backups no se marcarán como probados hasta disponer de implementación y restore real.
