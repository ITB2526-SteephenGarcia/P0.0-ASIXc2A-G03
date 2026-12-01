# Sprint 3 — 01/12/2026

## Objetivo

Mejorar disponibilidad, trazabilidad y seguridad de la aplicación.

## Monitorización

Se evolucionó el monitor para ejecutarse independientemente del navegador mediante systemd.

Configuración final:

- check cada 5 s;
- 2 fallos para DOWN;
- 2 OK para RECOVERED;
- heartbeat cada 5 min;
- 5 muestras antes y 5 después de incidencias.

Se añadieron:

- `monitoring_history`;
- `incidents`;
- panel admin;
- histórico live;
- alertas visuales;
- email de incidencia/recuperación.

## Prueba FTP

Se detuvo `inetd.service` de F-NCC.

Resultado:

- F-NCC siguió ONLINE;
- FTP 21 pasó a no disponible;
- se creó SERVICE_DOWN;
- al iniciar de nuevo inetd se resolvió automáticamente.

Esto validó la diferencia entre fallo de máquina y de servicio.

## Auditoría

Se implementó registro de:

- login correcto;
- login fallido;
- logout;
- CREATE;
- UPDATE;
- DELETE.

Los UPDATE muestran diferencias antes/después.

## Email

PHPMailer quedó operativo mediante SMTP/STARTTLS. Los secretos se almacenan fuera del repositorio.

## HTTPS

Se creó una CA interna y un certificado para:

```text
w-ncc.asix3jyt.local
```

NGINX quedó configurado con:

```text
HTTP 80 -> 301 -> HTTPS 443
TLS 1.2 / TLS 1.3
```

Se añadió forwarding 443 en R-NCC y regla UFW en W-NCC.

Windows confía en la CA interna y accede sin advertencia.

## Monitorización HTTPS

W-NCC dejó de monitorizar HTTP 80 como servicio principal y pasó a comprobar:

```text
HTTPS 443
```

## Backups

Se definió el siguiente trabajo: auditar R-NCC, W-NCC, B-NCC y F-NCC antes de crear scripts. W-NCC ya tiene auditoría inicial cerrada. No se considera aún un sistema de backups implementado.

## Resultado

Sprint con mejoras en:

- disponibilidad;
- seguridad;
- evidencias;
- trazabilidad;
- experiencia de administración.

## Pendiente

- completar backups/restore;
- consolidar evidencias;
- revisar rúbrica del profesor.
