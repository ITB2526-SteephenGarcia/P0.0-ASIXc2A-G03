# Proceso del proyecto

Esta carpeta recoge la evolución cronológica de **P.0-ASIXc2A-G03**.

## Integrantes

- Taylor Uriña
- Steephen Garcia

## Documentos base

- [Estudio previo](./Estudio_Previo_Tecnologias.md)
- [Planificación, recursos y riesgos](./Planificacion_Recursos_Riesgos.md)
- [Juego de pruebas](./Juego_de_Pruebas.md)
- [Plan de evidencias actuales](./Evidencias/README.md) — capturas esenciales integradas en la documentación técnica; no se recrean capturas de sprints antiguos.
- [Evidencias del juego de pruebas](./Evidencias/README.md)
- [Estado de entrega 09/12](./Estado_Actual.md)
- [Checklist de demo](./Checklist_Demo_09_12_26.md)

## Cronología

### Sprint 1

- [07/10/2026 - Planificación inicial](./Sprint.1_07_10_26.md)
- [14/10/2026 - Revisión de planificación](./Sprint.1_14_10_26.md)
- [20/10/2026 - Inicio del despliegue técnico](./Sprint.1_20_10_26.md)
- [21/10/2026 - W-NCC y NGINX](./Sprint.1_21_10_26.md)
- [27/10/2026 - MVP 1](./Sprint.1_27_10_26_mvp.md)

### Sprint 2

- [28/10/2026 - Reorganización](./Sprint.2_28_10_26.md)
- [03/11/2026 - Ampliación técnica](./Sprint.2_03_11_26.md)
- [23/11/2026 - Integración y seguridad](./Sprint.2_23_11_26.md)

### Sprint 3

- [01/12/2026 - Monitorización, auditoría y HTTPS](./Sprint.3_01_12_26.md)

### Cierre para tutor

- **09/12/2026** — revisión completa del repositorio, actualización de documentación y preparación de demostración.

## Evolución técnica

La solución evolucionó desde una infraestructura básica hasta una arquitectura multicapa con:

- DMZ e Intranet;
- backend privado W-NCC↔B-NCC;
- routing, DHCP, DNS, NAT y firewall;
- NGINX/PHP;
- MySQL;
- FTP;
- autenticación y sesiones;
- roles;
- CRUD;
- auditoría;
- monitorización;
- incidencias;
- alertas por email;
- HTTPS con CA interna;
- histórico técnico optimizado.

## Estado del corte 09/12

La infraestructura principal, la aplicación, la seguridad, HTTPS y la monitorización están listas para demostración.

El trabajo académico restante se centra en:

- evidencias finales;
- revisión de rúbrica;
- defensa.

No se atribuye en este corte una funcionalidad automatizada de backup/restauración.

## Herramientas utilizadas

- IsardVDI
- ProofHub
- GitHub
- Ubuntu / Windows
- NGINX
- PHP 8.1 / PHP-FPM
- MySQL 8
- BIND9
- isc-dhcp-server
- UFW
- OpenSSL
- PHPMailer
- systemd
- SSH

## Objetivo de esta documentación

Mostrar de forma trazable:

- qué se hizo;
- cuándo;
- por qué;
- qué problemas aparecieron;
- cómo se corrigieron;
- qué se puede demostrar actualmente.

La documentación operativa se encuentra en [Doc_Administrador](../Doc_Administrador/).
