# Problemas frecuentes

## La web no carga

Comprueba:

```text
https://w-ncc.asix3jyt.local/
```

Si falla, verifica conexión a la Intranet y contacta con el administrador.

## El nombre no resuelve

El cliente debe usar:

```text
DNS: 192.168.20.1
```

Windows:

```powershell
nslookup w-ncc.asix3jyt.local
ipconfig /flushdns
```

Resultado esperado:

```text
192.168.10.10
```

## HTTPS no conecta

Comprobar:

```powershell
Test-NetConnection 192.168.10.10 -Port 443
```

Si el ping funciona pero 443 falla, puede existir un problema de firewall/forwarding.

## Aviso de certificado

El cliente debe confiar en `ASIX G03 Internal CA`.

No instalar claves privadas. Solo se distribuye el certificado público de la CA.

## Login incorrecto

Revisar usuario, contraseña, mayúsculas y espacios. No enviar la contraseña por capturas ni mensajes.

## Acceso denegado

Un lector no puede ejecutar funciones administrativas. El servidor puede responder HTTP 403.

## No aparecen datos

Puede existir una incidencia entre W-NCC y B-NCC/MySQL. No modificar la configuración desde el cliente.

## Información antigua

Usar:

```text
Ctrl + F5
```

## FTP no conecta

Servidor:

```text
192.168.10.20:21
```

Puede fallar por F-NCC, `inetd`, R-NCC o firewall.

## Monitorización marca una incidencia

Una incidencia se confirma tras comprobaciones consecutivas. Si el problema se recupera, el sistema la marcará como RESUELTA automáticamente.

## Qué indicar al administrador

- equipo;
- hora;
- operación;
- mensaje;
- captura sin secretos.

## Qué no debe hacer el usuario

- cambiar firewall;
- reiniciar servidores;
- modificar MySQL;
- cambiar certificados;
- compartir credenciales;
- instalar claves privadas.
