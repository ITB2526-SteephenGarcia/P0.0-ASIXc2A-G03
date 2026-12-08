# Cliente Linux

## Función

Segundo cliente de validación de la Intranet.

## Configuración

```text
IP:      192.168.20.20/24
Gateway: 192.168.20.1
DNS:     192.168.20.1
```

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

## Validación

```bash
ip a
ip route
ping 192.168.20.1
nslookup w-ncc.asix3jyt.local
curl -I https://w-ncc.asix3jyt.local
nc -zv 192.168.10.20 21
```

Si la CA interna aún no estuviera instalada, `curl -k` puede utilizarse únicamente como diagnóstico temporal; no es la validación TLS ideal.

## Monitorización

W-NCC supervisa la conectividad de Linux.

Si Linux deja de responder durante dos checks consecutivos:

```text
MACHINE_DOWN -> OPEN
```

Tras dos respuestas correctas:

```text
RECOVERED -> RESOLVED
```

## Criterios

- [x] IP de Intranet
- [x] gateway R-NCC
- [x] DNS interno definido
- [x] comunicación con la infraestructura validada
- [x] integración con monitorización
- [x] sin acceso directo necesario a B-NCC

Para la defensa conviene conservar una captura reciente de `ip a`, `ip route` y una prueba de acceso.
