# Instalación y preparación del cliente

## Objetivo

Preparar un cliente de Intranet para acceder de forma segura a los servicios.

## Windows

Configuración esperada:

```text
IP:      192.168.20.0/24
Gateway: 192.168.20.1
DNS:     192.168.20.1
```

Durante las pruebas Windows utilizó `192.168.20.100`.

Comprobar:

```powershell
ipconfig /all
Get-DnsClientServerAddress -AddressFamily IPv4
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
```

Resultado esperado de DNS:

```text
w-ncc.asix3jyt.local -> 192.168.10.10
```

## Linux

Dirección utilizada:

```text
192.168.20.20/24
```

Gateway:

```text
192.168.20.1
```

Comprobaciones:

```bash
ip a
ip route
ping 192.168.20.1
nslookup w-ncc.asix3jyt.local
```

## HTTPS

URL:

```text
https://w-ncc.asix3jyt.local/
```

El certificado está firmado por la CA interna del proyecto. En Windows se instala el certificado público de `ASIX G03 Internal CA` en el almacén de raíces de confianza.

No distribuir la clave privada de la CA.

## Acceso

Una vez preparado el cliente:

```text
https://w-ncc.asix3jyt.local/
```

## FTP

```powershell
ftp 192.168.10.20
```

## Checklist

- [ ] dirección de Intranet
- [ ] gateway R-NCC
- [ ] DNS R-NCC
- [ ] nombre W-NCC resuelve
- [ ] puerto 443 accesible
- [ ] certificado confiado
- [ ] login de aplicación funciona
