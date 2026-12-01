# Planificación, recursos, responsables y riesgos

## Integrantes

- Taylor Uriña
- Steephen Garcia

## Responsabilidades

| Área | Responsable principal | Apoyo |
|---|---|---|
| R-NCC / red | Taylor | Steephen |
| W-NCC / aplicación | Taylor | Steephen |
| B-NCC / MySQL | Taylor | Steephen |
| F-NCC / FTP | Taylor | Steephen |
| Cliente Windows | Taylor | Steephen |
| Cliente Linux | Steephen | Taylor |
| Monitorización / HTTPS | Taylor | Steephen |
| Backups / restore | Steephen | Taylor |
| Pruebas y documentación | Ambos | Ambos |

## Fases

1. análisis y planificación;
2. redes;
3. servicios;
4. backend multicapa;
5. aplicación y seguridad;
6. auditoría/monitorización;
7. HTTPS;
8. backups y recuperación;
9. evidencias y defensa.

## Cronología resumida

| Fecha | Hito |
|---|---|
| 07/10/2026 | planificación |
| 20-27/10/2026 | infraestructura y MVP |
| 28/10-23/11/2026 | integración, documentación y seguridad |
| 25/11/2026 | juego de pruebas |
| 01/12/2026 | monitorización avanzada, alertas y HTTPS |

## Recursos

### Infraestructura

- IsardVDI;
- R-NCC;
- W-NCC;
- B-NCC;
- F-NCC;
- Windows;
- Linux.

### Software

- Ubuntu Server;
- Windows;
- NGINX;
- PHP 8.1/PHP-FPM;
- MySQL 8;
- BIND9;
- isc-dhcp-server;
- UFW;
- inetd/FTP;
- Composer/PHPMailer;
- systemd.

## Riesgos técnicos

| Riesgo | Impacto | Mitigación actual |
|---|---|---|
| Error de routing | Alto | validación de rutas/gateway |
| MySQL expuesto | Alto | backend privado + UFW |
| DNS incorrecto | Alto | R-NCC como DNS y pruebas nslookup |
| HTTP sin cifrar | Alto | HTTPS 443 + redirect 301 |
| Certificado no confiado | Medio | CA interna en clientes |
| Caída silenciosa de servicio | Alto | monitor cada 5 s |
| Falso positivo monitor | Medio | 2 fallos / 2 recuperaciones |
| Pérdida de datos | Alto | sistema de backups en desarrollo |
| Secreto publicado | Alto | secretos fuera de GitHub |
| Permisos excesivos en config | Alto | hallazgo documentado; hardening pendiente |
| Dependencia de R-NCC | Alto | documentación y futuro plan de recuperación |
| Dependencia de W-NCC | Alto | monitorización + backup futuro |

## Riesgo de pérdida de datos

No se considera resuelto todavía. El sistema de backups está en fase de auditoría y debe incluir:

- dumps MySQL;
- configuración;
- SHA256;
- validación;
- retención;
- systemd timers;
- copia fuera del origen;
- restore real en entorno de prueba.

## Seguimiento

```text
Backlog -> To Do -> In Progress -> Test/Review -> Done
```

## Estado

### Completado

- red segmentada;
- DHCP/DNS/NAT;
- W-NCC;
- B-NCC;
- FTP;
- aplicación;
- roles/CRUD;
- auditoría;
- monitorización;
- alertas email;
- HTTPS;
- juego de pruebas actualizado.

### En curso

- auditoría de backups;
- estrategia de restore;
- recopilación de evidencias;
- revisión de rúbrica.

## Criterio de honestidad documental

Una función no se marca como completada hasta existir implementación y prueba real. Por ello backups/restauración permanecen como **en desarrollo**.
