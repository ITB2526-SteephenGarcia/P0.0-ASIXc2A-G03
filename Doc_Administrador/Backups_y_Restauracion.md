# Política de copias de seguridad y restauración — ASIX G03

> **Estado: propuesta en validación.** Este documento describe el diseño inicial aprobado como línea de trabajo. **No se debe afirmar que los backups están automatizados ni que se han restaurado hasta completar y registrar las pruebas reales.**
>
> Inicio de replanteamiento: 09/12/2026. Alternativa sencilla a Acronis y NAS, sin modificar la topología.

## 1. Objetivo

Proteger datos y configuraciones esenciales de los servidores R-NCC, W-NCC, B-NCC y F-NCC, permitir su recuperación controlada y demostrar el funcionamiento ante el tutor.

Se utilizarán herramientas estándar y explicables en Ubuntu: `tar`, `gzip`, `mysqldump`, `sha256sum`, SSH y `systemd`. `rsync` se utilizará para una segunda copia cuando se verifiquen origen, destino y conectividad.

## 2. Arquitectura conservada

| Red | Direccionamiento | Equipos |
|---|---|---|
| DMZ | 192.168.10.0/24 | R-NCC .10.1, W-NCC .10.10, F-NCC .10.20 |
| Intranet | 192.168.20.0/24 | R-NCC .20.1, Windows .20.100, Linux .20.20 |
| Backend | 192.168.30.0/24 | W-NCC .30.1, B-NCC .30.10 |

**B-NCC no está conectado directamente a R-NCC.** Su acceso se realiza únicamente a través de W-NCC y el backend existente. No se crea ninguna cuarta red, NAS o interfaz nueva para este plan.

## 3. Elementos que debemos proteger

| Máquina | Datos y configuraciones prioritarias | Método propuesto |
|---|---|---|
| R-NCC | /etc/netplan, /etc/dhcp, /etc/bind, /etc/ufw, configuración de forwarding/NAT y scripts propios | Archivo tar.gz + registro de configuraciones de ejecución |
| W-NCC | /var/www/html, /etc/nginx, /etc/php/8.1, unidades systemd del monitor, composer.json y composer.lock | Archivos tar.gz por grupos |
| W-NCC sensibles | /var/www/config y material privado de /etc/nginx/ssl | Copia **cifrada** y almacenada con permisos restringidos |
| B-NCC | Base de datos MySQL equipaments y /etc/mysql | mysqldump consistente + tar.gz de configuración |
| F-NCC | /etc/inetd.conf, configuración del servicio FTP y directorios reales con archivos | tar.gz tras localizar rutas mediante auditoría |

No respaldar `/var/www/vendor` como fuente principal si puede reconstruirse con Composer. No incluir archivos temporales ni copias históricas obsoletas sin justificación.

**Advertencia TLS:** no generar un tar.gz sin cifrar de todo `/etc/nginx` y después tratarlo como no sensible, porque `/etc/nginx/ssl/` puede contener claves privadas. Separar material privado y protegerlo mediante cifrado antes de transferirlo.

## 4. Política propuesta (por confirmar con espacio real)

| Elemento | Propuesta |
|---|---|
| Periodicidad | Diaria, horario sin uso (ejemplo 02:00) |
| Tipo | Copia selectiva completa; exportación lógica de MySQL |
| Retención | 7 diarias + 4 semanales + 3 mensuales |
| Integridad | `sha256sum` por artefacto y `sha256sum -c` |
| Compresión | `gzip` y verificación `gzip -t` |
| Automatización | `systemd` service + timer con `OnCalendar` |
| Persistencia de calendario | `Persistent=true` para recuperar ejecuciones omitidas |
| Log | `/var/log/asix-backup/backup.log` |
| Estado para futura interfaz | `/var/lib/asix-backup/status.json` |
| Destino local | `/srv/backups/` en cada máquina |
| Segunda copia | Otra máquina existente mediante SSH, después de verificar permisos y rutas |
| Recuperación | Archivos en directorio de prueba; MySQL en BD temporal distinta de producción |

La retención se confirmará tras medir espacio disponible y tamaño estimado de cada copia. Las series semanales y mensuales deben conservarse de forma independiente para no borrar sus únicos ejemplares con una política diaria.

Una copia local en el mismo disco **no es una estrategia de recuperación ante fallo de disco**; es solo la primera etapa. La segunda copia debe estar en otro equipo o medio, protegida frente a lectura/borrado indebidos.

## 5. Seguridad

- No guardar contraseñas ni claves privadas en GitHub.
- No pasar contraseñas de MySQL mediante argumentos visibles de proceso o archivos del proyecto.
- Preferir autenticación de socket local para `mysqldump` si la auditoría confirma que está disponible; si no, utilizar un mecanismo de credenciales local con permisos restringidos.
- Ejecutar backups como usuario con permisos mínimos necesarios y proteger las rutas con permisos adecuados.
- Para transferencias entre máquinas, usar SSH, nunca FTP en claro.
- Cifrar los artefactos que contengan credenciales, datos sensibles o claves privadas, tanto para almacenamiento como transferencia.
- El usuario de transporte no debe disponer de permisos administrativos generales ni de borrado sobre todo el histórico de copias.
- Validar rutas de destino y política de retención antes de eliminar archivos. No usar `rm -rf` sobre rutas variables sin validar.
- Registrar fallos con código de salida distinto de cero y conservar los mensajes suficientes para diagnosticar errores.

## 6. Primera fase: auditoría no destructiva

**No modificar configuraciones de red, firewall, DNS, NGINX ni MySQL durante esta fase.**

### En W-NCC

```bash
hostnamectl --static
df -h / /srv 2>/dev/null
command -v tar gzip sha256sum rsync ssh mysqldump gpg
sudo du -sh /var/www/html /var/www/config /etc/nginx /etc/php/8.1/fpm /etc/php/8.1/cli 2>/dev/null
sudo ls -ld /srv /srv/backups /var/log/asix-backup 2>/dev/null || true
systemctl list-timers --all | grep -Ei 'backup|snapshot|rsync' || true
```

**No usar `cat` sobre `/var/www/config` ni sobre claves privadas.** Solamente comprobar tamaños y permisos.

### En B-NCC (acceder desde W-NCC)

```bash
hostnamectl --static
df -h /
command -v mysqldump mysql tar gzip sha256sum
sudo systemctl is-active mysql
sudo du -sh /var/lib/mysql /etc/mysql 2>/dev/null
```

La viabilidad de `sudo mysql` sin contraseña se comprobará por separado, sin mostrar secretos.

### En R-NCC y F-NCC

Registrar espacio, servicios, rutas de configuración, usuarios de transporte disponibles y conectividad SSH **antes** de diseñar una segunda ubicación.

## 7. Implementación prevista (solo después de auditar)

### Etapa A — Copia manual de W-NCC

Crear estructura `/srv/backups/w-ncc`, verificar permisos, generar archivos temporales, comprimir, comprobar tamaño, ejecutar `sha256sum` y `gzip -t`, y registrar fecha y resultado.

### Etapa B — Copia manual de MySQL

Generar un dump con `mysqldump` y opciones apropiadas al motor de tablas. Para InnoDB se evaluará `--single-transaction --quick --no-tablespaces`. Asegurar que un fallo en cualquiera de las fases de un pipe produce un código de error y que no se conserva un archivo incompleto como válido.

### Etapa C — R-NCC y F-NCC

Guardar configuraciones y datos seleccionados con sus checksums. No incluir carpetas completas de sistema sin necesidad.

### Etapa D — Automatización

Crear unidades `.service` y `.timer`, validar sintaxis, ejecutar una vez manualmente y después habilitar la programación.

### Etapa E — Retención y segunda copia

Implantar y probar retención segura. Transferir a otro equipo existente y registrar el éxito de la transferencia, sin alterar la topología actual.

### Etapa F — Recuperación

1. Restaurar un archivo de prueba a un directorio diferente y comparar hash/contenido.
2. Restaurar la base de datos en `equipaments_restore_test` o equivalente, nunca sobre `equipaments` de producción.
3. Ejecutar recuentos/comprobaciones de los datos recuperados.
4. Capturar evidencia de integridad, tiempo de recuperación y resultado.
5. Marcar cada prueba como validada solamente tras completarse.

## 8. Evidencias mínimas para el tutor

| Evidencia | Estado inicial |
|---|---|
| Inventario de rutas y espacio | Pendiente |
| Primer tar.gz de W-NCC, `gzip -t`, `sha256sum -c` | Pendiente |
| Primer dump MySQL verificable | Pendiente |
| Backup R-NCC y F-NCC | Pendiente |
| Timer habilitado y ejecución registrada | Pendiente |
| Política de retención comprobada | Pendiente |
| Segunda copia SSH fuera del origen | Pendiente |
| Restauración de archivos en ruta de prueba | Pendiente |
| Restauración MySQL en BD temporal | Pendiente |

## 9. Documentación del seguimiento

Para cada fase registrar:

- fecha y máquina;
- objetivo y comandos utilizados (sin secretos);
- evidencia del resultado;
- fallos/incidencias y cómo se resolvieron;
- criterio de aceptación;
- estado final: pendiente, probado o completado.

**Este documento debe actualizarse con salidas reales de las máquinas, no con resultados esperados convertidos en hechos.**
