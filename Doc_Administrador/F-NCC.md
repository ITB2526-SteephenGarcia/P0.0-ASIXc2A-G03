# F-NCC

## Función

Servidor FTP de la DMZ.

```text
IP:   192.168.10.20
FTP:  21/tcp
```

## Servicio

El puerto 21 está gestionado por:

```text
inetd.service
```

Comprobación:

```bash
sudo systemctl status inetd
sudo ss -lntp | grep :21
```

Para detener/iniciar en pruebas controladas:

```bash
sudo systemctl stop inetd
sudo systemctl start inetd
```

## Acceso

Los clientes de Intranet llegan a F-NCC a través de R-NCC.

## Monitorización

W-NCC comprueba:

- conectividad de F-NCC;
- disponibilidad de FTP 21.

Esto permite distinguir:

```text
Máquina ONLINE + FTP DOWN = SERVICE_DOWN
Máquina OFFLINE            = MACHINE_DOWN
```

## Prueba de incidencia

F-NCC se ha utilizado para validar el sistema de monitorización: detener `inetd` genera una incidencia de servicio y arrancarlo de nuevo provoca recuperación automática.

## Backups

La auditoría específica de F-NCC todavía debe cerrar rutas de configuración, datos FTP y usuarios antes de definir el script final.
