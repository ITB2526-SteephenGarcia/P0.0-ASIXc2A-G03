# R-NCC

## Función

R-NCC es el router/firewall de la infraestructura.

Servicios:

- routing;
- IPv4 forwarding;
- DHCP;
- DNS;
- NAT;
- UFW;
- acceso administrativo.

## Direcciones

```text
DMZ:      192.168.10.1/24
Intranet: 192.168.20.1/24
```

## Forwarding

```bash
sysctl net.ipv4.ip_forward
```

Esperado:

```text
net.ipv4.ip_forward = 1
```

## DNS

Zona:

```text
asix3jyt.local
```

R-NCC resuelve W-NCC como `192.168.10.10`. Los clientes deben utilizar `192.168.20.1` como DNS.

> 📸 **EVIDENCIA PENDIENTE — DNS y parámetros del cliente (PT-005/PT-007/PT-034).**
>
> **Qué capturar:** PowerShell de Windows mostrando el DNS realmente configurado en la interfaz de Intranet y `nslookup w-ncc.asix3jyt.local` con respuesta `192.168.10.10`. Es más útil que una captura de ping.
>
> **Archivo previsto:** `PT-007_DNS_Windows.png`. **Estado:** pendiente de comprobación y captura actual.


## DHCP

El cliente Windows validó configuración dentro de `192.168.20.0/24`, con gateway y DNS en `192.168.20.1`.

## NAT

R-NCC aplica MASQUERADE a las redes internas autorizadas hacia la interfaz exterior.

Persistencia:

```text
/etc/ufw/before.rules
```

## Firewall / forwarding

Reglas observadas y relevantes:

```text
Intranet -> F-NCC 21/tcp       ALLOW FWD
Intranet -> W-NCC 80/tcp       ALLOW FWD
Intranet -> W-NCC 443/tcp      ALLOW FWD
```

El 443 se añadió al desplegar HTTPS.

## Administración

Desde Windows:

```text
Windows -> SSH R-NCC -> SSH W-NCC/F-NCC
```

Esto mantiene a R-NCC como punto de salto hacia la DMZ.

## Diagnóstico

```bash
ip a
ip route
sysctl net.ipv4.ip_forward
sudo ufw status numbered
sudo systemctl status bind9
sudo systemctl status isc-dhcp-server
sudo iptables -t nat -L POSTROUTING -n -v
```

## Monitorización

W-NCC comprueba R-NCC mediante DNS 53 y conectividad.

## Backups

R-NCC está pendiente de completar su auditoría específica de backups. Deben revisarse Netplan, DHCP, BIND, UFW, sysctl, NAT y scripts propios antes de escribir automatización definitiva.
