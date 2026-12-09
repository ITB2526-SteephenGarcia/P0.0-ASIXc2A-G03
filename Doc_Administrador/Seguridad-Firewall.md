# Seguridad y firewall

## 1. Objetivo

La seguridad del proyecto se basa en segmentación de red, mínimo privilegio, filtrado, autenticación, auditoría y cifrado del servicio web.

## 2. Segmentación

Redes:

```text
DMZ      192.168.10.0/24
Intranet 192.168.20.0/24
Backend  192.168.30.0/24
```

B-NCC solo se conecta con W-NCC por backend.

## 3. R-NCC

R-NCC controla el tráfico entre Intranet y DMZ.

Reglas funcionales relevantes actualmente:

```text
Intranet -> W-NCC:80   ALLOW FWD
Intranet -> W-NCC:443  ALLOW FWD
Intranet -> F-NCC:21   ALLOW FWD
```

El puerto 80 de W-NCC se conserva para redirección a HTTPS. El servicio web real se presta en 443.

Comprobación:

```bash
sudo ufw status numbered
```

## 4. W-NCC

UFW permite desde la Intranet:

```text
192.168.20.0/24 -> 80/tcp
192.168.20.0/24 -> 443/tcp
```

SSH administrativo se limita al origen definido por la arquitectura.

## 5. B-NCC

MySQL y SSH se restringen al origen backend de W-NCC:

```text
192.168.30.1 -> 3306/tcp
192.168.30.1 -> 22/tcp
```

Los clientes de Intranet no deben poder acceder directamente a B-NCC.

## 6. HTTPS

W-NCC usa una CA interna:

```text
ASIX G03 Internal CA
```

y un certificado para:

```text
w-ncc.asix3jyt.local
```

NGINX acepta:

```text
TLSv1.2
TLSv1.3
```

La clave privada de servidor y la clave privada de la CA no se publican en GitHub.

## 7. Redirección

```text
http://w-ncc.asix3jyt.local
            |
            v
301 Moved Permanently
            |
            v
https://w-ncc.asix3jyt.local
```

## 8. Confianza en clientes

El certificado público de la CA puede instalarse en el almacén de raíces de confianza de los clientes del laboratorio.

En Windows se validó la instalación de `ASIX G03 Internal CA`. Firefox puede utilizar el almacén del sistema cuando la política correspondiente está habilitada.

## 9. Aplicación

Controles:

- autenticación;
- sesiones;
- roles;
- rutas administrativas protegidas;
- HTTP 403 para acceso no autorizado;
- contraseñas almacenadas como hash;
- cuentas MySQL con privilegios distintos.

## 10. Auditoría

Se registran eventos de login, logout y CRUD. No se almacenan contraseñas ni hashes en el log.

## 11. Secretos

No deben versionarse:

- credenciales MySQL;
- App Password SMTP;
- claves privadas TLS;
- clave privada CA;
- claves SSH privadas;
- dumps de producción;
- contraseñas.

Las configuraciones sensibles se mantienen fuera del webroot, en `/var/www/config`.

## 12. Hallazgo pendiente

La auditoría de backups detectó permisos demasiado amplios en al menos un fichero sensible de `/var/www/config`. Este punto se mantiene como tarea de hardening pendiente y debe corregirse de forma controlada verificando que PHP-FPM conserva acceso.

## 13. Validación

```bash
sudo ufw status numbered
sudo nginx -t
sudo ss -lntp | grep -E ':80|:443'
```

Desde Windows:

```powershell
Test-NetConnection 192.168.10.10 -Port 443
```

El resultado validado fue `TcpTestSucceeded : True`.

> 📸 **EVIDENCIA PENDIENTE — Política de acceso (PT-009).**
>
> **Qué capturar:** salida real de `sudo ufw status numbered` en R-NCC mostrando las reglas de forwarding específicas a W-NCC:443 y F-NCC:21. No hace falta fotografiar cada regla de cada máquina.
>
> **Archivo previsto:** `PT-009_Firewall_RNCC.png`. **Estado:** pendiente de captura actual.


## 14. Principios aplicados

- mínimo privilegio;
- segmentación;
- deny-by-default donde procede;
- cifrado en tránsito para la web;
- separación de secretos;
- trazabilidad mediante auditoría;
- monitorización continua.
