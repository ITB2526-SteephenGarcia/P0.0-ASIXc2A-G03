# Planificación, recursos, responsables y riesgos

## 1. Equipo

- Taylor Uriña
- Steephen Garcia

## 2. Reparto

| Área | Responsable principal | Apoyo |
|---|---|---|
| R-NCC / red | Taylor | Steephen |
| W-NCC / aplicación | Taylor | Steephen |
| B-NCC / MySQL | Taylor | Steephen |
| F-NCC / FTP | Taylor | Steephen |
| Windows | Taylor | Steephen |
| Linux | Steephen | Taylor |
| Monitorización / HTTPS | Taylor | Steephen |
| Pruebas / documentación | Ambos | Ambos |

## 3. Fases ejecutadas

1. análisis y planificación;
2. creación de redes;
3. routing, DHCP, DNS, NAT y firewall;
4. despliegue web y base de datos;
5. backend privado;
6. FTP y clientes;
7. aplicación web;
8. autenticación y roles;
9. CRUD;
10. seguridad;
11. auditoría;
12. monitorización;
13. alertas;
14. HTTPS;
15. juego de pruebas;
16. revisión documental y preparación de defensa.

## 4. Cronología

| Fecha | Hito |
|---|---|
| 07/10/2026 | planificación inicial |
| 20-27/10/2026 | infraestructura y MVP |
| 28/10-23/11/2026 | integración, documentación y seguridad |
| 25/11/2026 | juego de pruebas |
| 01/12/2026 | auditoría, monitorización y HTTPS |
| 09/12/2026 | consolidación de documentación para tutor |

## 5. Recursos

### Infraestructura

- IsardVDI;
- R-NCC;
- W-NCC;
- B-NCC;
- F-NCC;
- Windows;
- Linux.

### Tecnologías

- Ubuntu Server;
- Windows;
- NGINX;
- PHP 8.1/PHP-FPM;
- MySQL 8;
- BIND9;
- isc-dhcp-server;
- UFW;
- inetd/FTP;
- OpenSSL;
- Composer;
- PHPMailer;
- systemd.

### Gestión

- ProofHub;
- GitHub;
- terminal Linux;
- PowerShell;
- Firefox.

## 6. Dependencias

| Elemento | Depende de |
|---|---|
| Clientes | R-NCC |
| W-NCC | R-NCC + B-NCC |
| B-NCC | W-NCC como origen autorizado |
| F-NCC | R-NCC para acceso desde Intranet |
| Aplicación | NGINX + PHP-FPM + MySQL |
| HTTPS | NGINX + certificado + forwarding 443 |
| Monitorización | W-NCC + conectividad + BD |
| Email | W-NCC + SMTP |

## 7. Riesgos técnicos

| Riesgo | Impacto | Mitigación aplicada |
|---|---|---|
| Routing incorrecto | Alto | rutas y gateways validados |
| MySQL expuesto | Alto | backend privado + UFW |
| DNS incorrecto | Alto | R-NCC como DNS y pruebas nslookup |
| Tráfico web sin cifrar | Alto | HTTPS y redirect 301 |
| Certificado no confiado | Medio | CA interna en cliente |
| Acceso admin indebido | Alto | roles + HTTP 403 |
| Caída silenciosa | Alto | monitorización cada 5 s |
| Falsos positivos | Medio | 2 fallos / 2 recuperaciones |
| Pérdida de trazabilidad | Medio | audit_log |
| Secreto publicado | Alto | secretos fuera de GitHub |
| Permisos excesivos en config | Alto | hallazgo identificado para hardening |
| Dependencia de R-NCC | Alto | documentación y diagnóstico |
| Dependencia de W-NCC | Alto | monitorización e incidencias |

## 8. Riesgos organizativos

| Riesgo | Mitigación |
|---|---|
| Reparto desigual | seguimiento en ProofHub |
| Documentación atrasada | actualización por sprints |
| Cambios no registrados | GitHub |
| Evidencias insuficientes | juego de pruebas |
| Confusión sobre estado real | Estado_Actual.md |

## 9. Seguimiento

```text
Backlog -> To Do -> In Progress -> Test/Review -> Done
```

## 10. Estado del corte 09/12

### Completado

- infraestructura;
- servicios;
- aplicación;
- seguridad;
- auditoría;
- monitorización;
- alertas;
- HTTPS;
- documentación principal;
- juego de pruebas.

### Trabajo académico restante

- evidencias finales;
- revisión de rúbrica;
- defensa.

## 11. Alcance

Este documento no atribuye un sistema automatizado de backup/restauración dentro del corte presentado. Cualquier trabajo posterior en esa área se documentará como ampliación separada.
