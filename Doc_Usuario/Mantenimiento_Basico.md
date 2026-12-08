# Mantenimiento básico

La administración de servidores corresponde al administrador. El usuario solo realiza comprobaciones seguras en su equipo.

## Navegador

Mantener Firefox/Chrome/Edge actualizado.

## Acceso

URL:

```text
https://w-ncc.asix3jyt.local/
```

Si se escribe HTTP, el servidor redirige a HTTPS.

## Red

El cliente debe permanecer conectado a la Intranet y utilizar R-NCC como gateway/DNS.

No cambiar manualmente direcciones, rutas o DNS sin indicación del administrador.

## Certificado

El navegador debe confiar en:

```text
ASIX G03 Internal CA
```

Si aparece una advertencia de certificado, comunicarla. No instalar archivos de clave privada.

## Caché

Recarga normal:

```text
F5
Ctrl + R
```

Sin caché:

```text
Ctrl + F5
```

## Sesión

Cerrar sesión siempre al terminar, especialmente en equipos compartidos.

## Cuenta administrativa

Usarla solo para tareas que requieran gestión. Para consulta normal es preferible una cuenta sin privilegios de escritura.

## Incidencias

Si la web muestra un problema o el usuario observa una anomalía, informar:

- equipo;
- hora;
- acción;
- mensaje;
- captura sin secretos.

## No modificar

El usuario no debe cambiar:

- R-NCC;
- W-NCC;
- B-NCC;
- F-NCC;
- firewall;
- MySQL;
- certificados;
- servicios;
- monitorización.

## Comprobaciones sencillas

Windows:

```powershell
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
```

Si el problema persiste, contactar con el administrador.
