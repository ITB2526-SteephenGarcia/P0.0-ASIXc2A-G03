# Cliente Linux

## Función

Segundo cliente de validación de la Intranet.

## Configuración

```text
IP:      192.168.20.20/24
Gateway: 192.168.20.1
DNS:     192.168.20.1
```

## Pruebas

```bash
ip a
ip route
ping 192.168.20.1
nslookup w-ncc.asix3jyt.local
curl -k -I https://w-ncc.asix3jyt.local
nc -zv 192.168.10.20 21
```

El uso de `-k` solo es aceptable como diagnóstico si la CA interna todavía no está instalada en el cliente. La situación ideal es confiar en la CA y usar HTTPS sin omitir validación.

## Arquitectura

```text
Linux 192.168.20.20
      |
      v
R-NCC 192.168.20.1
      |
      +--> W-NCC 192.168.10.10:443
      +--> F-NCC 192.168.10.20:21
```

Linux no accede directamente a B-NCC.

## Monitorización

W-NCC supervisa la conectividad de Linux. Si la VM está apagada, se genera una incidencia `MACHINE_DOWN` tras dos fallos consecutivos.

## Criterios

- [x] IP de Intranet configurada
- [x] gateway R-NCC
- [x] comunicación W-NCC↔Linux validada durante las pruebas
- [x] monitorización integrada
- [ ] conservar evidencia final actualizada para la entrega
