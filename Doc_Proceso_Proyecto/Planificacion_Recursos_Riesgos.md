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

## 9. Riesgos inherentes, prevencion y medios necesarios

Este apartado desarrolla de forma específica el criterio de la rúbrica sobre **riesgos inherentes a la ejecución del proyecto, prevención y medios necesarios**.

El proyecto se realiza principalmente sobre máquinas virtuales en IsardVDI y puestos informáticos. Por ello, los riesgos laborales físicos son reducidos, pero siguen existiendo riesgos asociados al puesto de trabajo, al material eléctrico y al cableado, además de los riesgos técnicos propios de la infraestructura.

### 9.1 Riesgos técnicos

| Riesgo | Impacto | Medida preventiva | Responsable | Medios necesarios |
|---|---|---|---|---|
| Error de routing o gateway | Alto | validar `ip route`, gateways y conectividad antes/después de cambios | responsable de red | terminal, documentación de red, pruebas ping/traceroute |
| Regla de firewall incorrecta | Alto | aplicar mínimo privilegio y comprobar UFW tras cada cambio | responsable de red | UFW, reglas documentadas, pruebas TCP |
| Exposición de MySQL | Alto | mantener B-NCC en backend privado y limitar 3306 a W-NCC | responsable B-NCC | UFW, red backend, `ss`, pruebas negativas |
| Cambio que deje NGINX sin servicio | Alto | ejecutar `nginx -t` antes de recargar | responsable W-NCC | NGINX, journalctl, copia de configuración controlada |
| Error de DNS | Alto | validar zona y resolución desde clientes antes de cerrar cambios | responsable R-NCC | BIND9, `nslookup`, `dig` |
| Pérdida o modificación accidental de datos | Alto | usar registros temporales para CRUD y evitar pruebas destructivas sobre producción | ambos | cuentas con privilegios limitados, auditoría, procedimiento de pruebas |
| Exposición de credenciales o claves | Alto | mantener secretos fuera de GitHub y del webroot; no mostrarlos en evidencias | ambos | `.gitignore`, permisos, configuración separada |
| Certificado o TLS mal configurado | Medio/Alto | validar NGINX, SAN, puerto 443 y confianza de la CA | responsable W-NCC | OpenSSL, NGINX, navegador, CA interna |
| Caída silenciosa de servicio | Alto | monitorización automática e incidencias | responsable W-NCC | systemd timer, panel, MySQL, email |
| Falso positivo de monitorización | Medio | exigir 2 fallos para DOWN y 2 OK para recuperación | responsable W-NCC | motor de monitorización y estado persistente |

### 9.2 Riesgos laborales y del puesto de trabajo

| Riesgo | Impacto | Medida preventiva | Responsable | Medios necesarios |
|---|---|---|---|---|
| Fatiga visual por uso prolongado de pantalla | Medio | pausas periódicas, distancia adecuada y ajuste de brillo | cada integrante | puesto de trabajo regulado y descansos |
| Mala postura / sobrecarga muscular | Medio | ajustar silla, pantalla y teclado; alternar tareas | cada integrante | mobiliario adecuado |
| Tropiezos por cableado | Bajo/Medio | mantener cables recogidos y zonas de paso despejadas | equipo | canalización/orden del puesto |
| Riesgo eléctrico de equipos | Alto | no manipular alimentación con equipos energizados y usar material en buen estado | equipo / centro | tomas adecuadas, regletas homologadas |
| Sobrecarga de trabajo o errores por fatiga | Medio | reparto de tareas, ProofHub y revisión entre compañeros | ambos | planificación, descansos y seguimiento |

### 9.3 Procedimiento preventivo ante cambios

Antes de un cambio relevante:

1. identificar el servicio afectado;
2. comprobar el estado inicial;
3. registrar la tarea;
4. aplicar el cambio mínimo necesario;
5. validar sintaxis/configuración;
6. comprobar conectividad y servicio;
7. revisar monitorización e incidencias;
8. documentar el resultado.

### 9.4 Medios disponibles

- IsardVDI para aislar las máquinas del proyecto;
- GitHub para control de cambios y documentación;
- ProofHub para planificación y seguimiento;
- UFW y segmentación de red;
- NGINX, OpenSSL y CA interna para HTTPS;
- BIND9 y DHCP para servicios de red;
- monitorización automática, incidencias y email;
- auditoría de aplicación para trazabilidad;
- documentación de administrador y usuario;
- juego de pruebas para validar cambios.

### 9.5 Responsabilidad y actuación

Cada integrante es responsable de validar los cambios que realiza. En cambios que afecten a routing, firewall, base de datos o seguridad, se realiza revisión conjunta antes de considerarlos cerrados.

Si un cambio provoca una incidencia:

1. detener cambios adicionales;
2. identificar la capa afectada;
3. consultar estado y logs;
4. restaurar la última configuración conocida funcional cuando proceda;
5. comprobar el servicio;
6. registrar la incidencia y la solución.

Con este apartado se deja documentada la identificación de riesgos técnicos y laborales, las medidas preventivas, responsables y medios necesarios para la ejecución del proyecto.

## 10. Seguimiento

```text
Backlog -> To Do -> In Progress -> Test/Review -> Done
```

## 11. Estado del corte 09/12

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

## 12. Alcance

Este documento no atribuye un sistema automatizado de backup/restauración dentro del corte presentado. Cualquier trabajo posterior en esa área se documentará como ampliación separada.
