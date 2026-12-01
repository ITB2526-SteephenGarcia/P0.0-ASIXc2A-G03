# Configuraciones del proyecto

Esta carpeta contiene configuraciones **sanitizadas** que ayudan a reproducir y verificar la infraestructura.

## Archivos

- `B-NCC-netplan.yaml` — red final de B-NCC.
- `R-NCC-nat-ufw.txt` — fragmento NAT persistente de R-NCC.
- `W-NCC-nginx-https.conf` — ejemplo de virtual host HTTP→HTTPS sin claves privadas.
- `asix-monitor.timer` — unidad timer del monitor automático.

## Qué NO se publica

- contraseñas;
- credenciales MySQL;
- App Password SMTP;
- claves SSH privadas;
- claves TLS privadas;
- clave privada de la CA;
- dumps reales de base de datos;
- archivos `/var/www/config` con secretos.

## HTTPS

Los certificados reales se almacenan en W-NCC bajo `/etc/nginx/ssl/`, pero únicamente la configuración no sensible puede versionarse. La CA privada no debe salir del servidor administrador.

## Monitorización

El timer ejecuta el worker cada 5 s. La lógica completa se documenta en:

[Monitorización](../Doc_Administrador/Monitorizacion.md)

## Nota

Los ejemplos del repositorio son evidencia de configuración y referencia de reconstrucción, pero no sustituyen una copia segura de los archivos reales del servidor.
