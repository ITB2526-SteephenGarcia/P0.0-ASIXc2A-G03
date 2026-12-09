# HTTPS y TLS en W-NCC

## Objetivo

Proteger la aplicación web con HTTPS dentro del laboratorio y eliminar el uso de HTTP en claro como acceso normal.

## URL

```text
https://w-ncc.asix3jyt.local/
```

## Diseño

```text
Cliente Intranet
   |
   | TCP 443
   v
R-NCC
   |
   | forwarding
   v
W-NCC / NGINX
   |
   +-- certificado servidor
   +-- PHP-FPM
```

HTTP 80 se conserva exclusivamente como redirección:

```text
HTTP -> 301 -> HTTPS
```

## CA interna

Nombre:

```text
ASIX G03 Internal CA
```

La CA firma el certificado de W-NCC.

La clave privada de CA es un secreto y no se publica.

## Certificado

Nombre DNS:

```text
w-ncc.asix3jyt.local
```

SAN utilizados:

```text
DNS: w-ncc.asix3jyt.local
IP:  192.168.10.10
```

## NGINX

Protocolos permitidos:

```text
TLSv1.2
TLSv1.3
```

Puertos:

```text
80  HTTP redirect
443 HTTPS
```

## Firewall

W-NCC:

```text
192.168.20.0/24 -> 443/tcp ALLOW
```

R-NCC:

```text
192.168.20.0/24 -> 192.168.10.10:443 ALLOW FWD
```

## Cliente Windows

El certificado público de la CA se copia al cliente y se instala en el almacén de autoridades raíz de confianza.

La copia administrativa se realizó pasando por R-NCC mediante SSH ProxyJump, respetando la arquitectura de acceso.

## DNS

Windows debe utilizar:

```text
192.168.20.1
```

y resolver:

```text
w-ncc.asix3jyt.local -> 192.168.10.10
```

## Validación

W-NCC:

```bash
sudo nginx -t
sudo ss -lntp | grep -E ':80|:443'
curl -I http://192.168.10.10
curl -k -I https://192.168.10.10
```

Windows:

```powershell
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
```

Resultado validado:

```text
TcpTestSucceeded : True
```

Firefox carga la aplicación mediante HTTPS con el certificado aceptado.

> 📸 **EVIDENCIA PENDIENTE — HTTPS y certificado confiado (PT-013/PT-014).**
>
> **Qué capturar:** Firefox con la URL `https://w-ncc.asix3jyt.local`, conexión segura y, si es posible, detalles del certificado emitido para W-NCC por `ASIX G03 Internal CA`. No incluir contraseñas ni sesiones sensibles.
>
> **Archivo previsto:** `PT-013_HTTPS_Firefox.png`. **Estado:** pendiente de captura actual.


## Seguridad

Nunca versionar:

- `*.key`;
- clave privada CA;
- App Password SMTP;
- credenciales de aplicación o MySQL.

La CA pública no es un secreto, pero la documentación del repositorio evita depender de distribuir certificados reales.
