# Estado actual del proyecto — 01/12/2026

## Completado

- arquitectura DMZ/Intranet/backend;
- R-NCC routing, DHCP, DNS, NAT y firewall;
- W-NCC NGINX/PHP;
- B-NCC MySQL 8;
- F-NCC FTP;
- aplicación web;
- roles lector/admin;
- CRUD;
- auditoría;
- monitorización automática;
- incidencias;
- alertas por email;
- HTTPS con CA interna;
- cliente Windows;
- cliente Linux configurado.

## Monitorización

- ciclo: 5 s;
- confirmación DOWN: 2 fallos;
- confirmación RECOVERED: 2 OK;
- heartbeat: 5 min;
- contexto: 5 muestras antes/después;
- W-NCC monitorizado en HTTPS 443.

## HTTPS

```text
https://w-ncc.asix3jyt.local
```

HTTP 80 redirige a HTTPS 443.

## Backups

Estado: **en desarrollo**.

La auditoría de W-NCC está cerrada. R-NCC, B-NCC y F-NCC deben cerrarse antes de escribir los scripts definitivos.

Objetivo:

- `/srv/backups`;
- SHA256;
- validación;
- retención;
- systemd timers;
- copia remota SSH/rsync;
- restore de prueba;
- secretos cifrados;
- status.json.

## Pendiente de cierre académico

- reunir evidencias del juego de pruebas;
- ejecutar/registrar las pruebas pendientes;
- completar sistema de backups y restore;
- revisar rúbrica y documentación final;
- preparar defensa.
