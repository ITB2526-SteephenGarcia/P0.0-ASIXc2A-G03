# Proceso del proyecto

Esta carpeta recoge la evolución cronológica de **P.0-ASIXc2A-G03**.

## Integrantes

- Taylor Uriña
- Steephen Garcia

## Documentos base

- [Estudio previo](./Estudio_Previo_Tecnologias.md)
- [Planificación, recursos y riesgos](./Planificacion_Recursos_Riesgos.md)
- [Juego de pruebas](./Juego_de_Pruebas.md)
- [Estado actual](./Estado_Actual.md)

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

## Evolución

El proyecto pasó de una infraestructura básica con DMZ/Intranet a una arquitectura multicapa con backend privado entre W-NCC y B-NCC.

Posteriormente se añadieron:

- login y sesiones;
- roles;
- CRUD;
- auditoría;
- monitorización automática;
- detección de incidencias;
- alertas por email;
- HTTPS con CA interna;
- histórico optimizado de monitorización.

## Estado actual

La infraestructura principal y la aplicación están desplegadas. El trabajo técnico pendiente más relevante es el sistema de backups/restauración, actualmente en fase de auditoría previa.

La fase académica pendiente se centra también en consolidar evidencias y revisar la rúbrica.

## Herramientas

- IsardVDI
- ProofHub
- GitHub
- Linux/Windows
- NGINX/PHP
- MySQL
- BIND9
- UFW
- systemd

## Objetivo de la documentación de proceso

Mostrar:

- qué cambió;
- por qué;
- qué pruebas se realizaron;
- qué incidencias aparecieron;
- qué tareas siguen pendientes.

La documentación operativa se mantiene en [Doc_Administrador](../Doc_Administrador/).
