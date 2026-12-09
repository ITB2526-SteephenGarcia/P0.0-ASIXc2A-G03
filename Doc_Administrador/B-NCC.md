# B-NCC

## Función

Servidor MySQL 8 aislado en la red backend.

```text
IP: 192.168.30.10/24
```

Solo W-NCC se conecta directamente mediante:

```text
W-NCC 192.168.30.1 -> B-NCC 192.168.30.10
```

B-NCC no está conectado directamente a R-NCC.

> 📸 **EVIDENCIA PENDIENTE — Conexión MySQL solo por el backend (PT-020/PT-021).**
>
> **Qué capturar:** en W-NCC una consulta SQL de solo lectura que demuestre la conexión a `192.168.30.10` y el número de registros, sin mostrar contraseñas ni ficheros de configuración. Si se aporta evidencia del aislamiento, mostrar la interfaz privada de B-NCC.
>
> **Archivo previsto:** `PT-020_MySQL_Backend.png`. **Estado:** pendiente de captura actual.


## MySQL

Puerto:

```text
3306/tcp
```

Base principal:

```text
equipaments
```

Datos documentados:

```text
889 filas
~622 register_id distintos
```

## Privilegios

- `bchecker`: lectura.
- `web_admin`: SELECT, INSERT, UPDATE, DELETE.

Las cuentas de aplicación se restringen al origen W-NCC backend.

## Seguridad

Firewall:

```text
192.168.30.1 -> 3306/tcp
192.168.30.1 -> 22/tcp
```

No se publican credenciales.

## Tablas adicionales de la aplicación

Además de los datos de equipamientos y usuarios, W-NCC utiliza tablas para:

- auditoría;
- histórico de monitorización;
- incidencias.

## Monitorización

W-NCC comprueba el puerto MySQL 3306. Si B-NCC responde al ping pero MySQL no acepta TCP, se genera una incidencia de servicio.

## Backups

B-NCC es el elemento más crítico del futuro sistema de backups. Antes de automatizar se debe completar la auditoría de MySQL, estrategia de credenciales, dumps y restore en una base temporal, nunca sobre producción.
