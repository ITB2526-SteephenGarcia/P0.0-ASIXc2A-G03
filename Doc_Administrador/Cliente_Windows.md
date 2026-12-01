# Cliente Windows

## Función

Cliente principal de Intranet para validar DHCP, DNS, routing, HTTPS, FTP y la aplicación web.

## Red

```text
IP utilizada: 192.168.20.100
Gateway:       192.168.20.1
DNS:           192.168.20.1
```

La IP puede variar si se utiliza DHCP, pero gateway y DNS deben apuntar a R-NCC.

## DNS

```powershell
nslookup w-ncc.asix3jyt.local
```

Resultado esperado:

```text
192.168.10.10
```

## HTTPS

```powershell
Test-NetConnection 192.168.10.10 -Port 443
```

Resultado validado:

```text
TcpTestSucceeded : True
```

URL:

```text
https://w-ncc.asix3jyt.local/
```

El cliente confía en `ASIX G03 Internal CA`.

## Acceso administrativo

La ruta prevista respeta el salto por R-NCC:

```text
Windows -> R-NCC -> W-NCC
```

Ejemplo:

```powershell
ssh isard@192.168.20.1
```

Para transferencias SSH directas hacia DMZ se puede usar ProxyJump cuando proceda.

## Aplicación

Desde Windows se validan:

- login;
- rol lector;
- rol admin;
- CRUD;
- auditoría;
- monitorización;
- HTTPS.

## FTP

```powershell
Test-NetConnection 192.168.10.20 -Port 21
ftp 192.168.10.20
```

El tráfico hacia F-NCC pasa por R-NCC.

## Diagnóstico

```powershell
ipconfig /all
Get-DnsClientServerAddress -AddressFamily IPv4
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
Test-NetConnection 192.168.10.20 -Port 21
```

## Seguridad

Windows no tiene acceso directo a B-NCC. No deben copiarse a este cliente claves privadas de servidor o de CA.
