# Manual FTP

Este documento explica cómo utilizar el servicio FTP de **P.0-ASIXc2A-G03**.

## Servidor

```text
IP:     192.168.10.20
DNS:    f-ncc.asix3jyt.local
Puerto: 21/TCP
```

## Comprobar conectividad

Desde Windows:

```powershell
Test-NetConnection 192.168.10.20 -Port 21
```

Resultado esperado:

```text
TcpTestSucceeded : True
```

## Conectar

```powershell
ftp 192.168.10.20
```

o:

```powershell
ftp f-ncc.asix3jyt.local
```

Introduce las credenciales proporcionadas por el administrador.

**No mostrar la contraseña en capturas.**

## Operaciones

Listar:

```text
ls
```

Descargar:

```text
get prueba_ftp.txt
```

Subir:

```text
put subida_windows.txt
```

Cerrar:

```text
bye
```

## Comandos básicos

| Comando | Función |
|---|---|
| `ls` | listar |
| `get archivo` | descargar |
| `put archivo` | subir |
| `pwd` | directorio remoto |
| `lcd` | directorio local |
| `bye` / `quit` | cerrar |

## Seguridad

FTP tradicional no cifra credenciales ni datos. En este proyecto se utiliza únicamente en la infraestructura de prácticas para demostrar transferencia, routing y firewall.

En un entorno real se preferiría SFTP o FTPS.

## Problemas

Si el puerto 21 no responde:

- comprobar F-NCC;
- comprobar `inetd.service`;
- comprobar R-NCC;
- comprobar firewall.

Consultar también [Problemas frecuentes](./Problemas_Frecuentes.md).

## Evidencias recomendadas para la defensa

- `Test-NetConnection` al puerto 21;
- login sin mostrar contraseña;
- `ls`;
- `get`;
- `put`.
