# Gestión de incidencias

## 1. Objetivo

W-NCC detecta automáticamente problemas de conectividad y servicio y mantiene un registro de incidencias en MySQL.

## 2. Tipos

```text
MACHINE_DOWN
SERVICE_DOWN
```

- `MACHINE_DOWN`: la máquina no responde.
- `SERVICE_DOWN`: la máquina responde, pero el servicio monitorizado no.

## 3. Estados

```text
OPEN
RESOLVED
```

Una incidencia abierta se cierra automáticamente cuando se confirma la recuperación.

## 4. Confirmación

Para reducir falsos positivos:

- 2 fallos consecutivos confirman caída;
- 2 comprobaciones correctas confirman recuperación.

La frecuencia del worker es de aproximadamente 5 s.

## 5. Datos

La tabla `incidents` conserva, entre otros:

- máquina;
- IP;
- servicio;
- puerto;
- tipo;
- severidad;
- estado;
- descripción;
- inicio;
- resolución;
- duración;
- estado de notificación.

## 6. Histórico técnico

`monitoring_history` no almacena todos los checks indefinidamente.

Política:

- heartbeat cada 5 minutos;
- 5 muestras anteriores a un evento;
- muestra del evento;
- 5 muestras posteriores.

Esto conserva contexto técnico sin generar una fila permanente cada 5 s.

## 7. Alertas web

La interfaz actualiza automáticamente:

- contador de incidencias activas;
- lista de incidencias;
- estado RESUELTA/ACTIVA;
- duración;
- toast de nueva incidencia;
- toast de recuperación.

## 8. Sonido

El frontend puede generar una señal sonora mediante Web Audio. Su reproducción depende de las políticas de autoplay/interacción del navegador.

## 9. Email

PHPMailer envía alertas a los administradores:

- al crear una incidencia;
- al resolverla.

No se envía un correo por cada comprobación.

Las credenciales SMTP se almacenan fuera del repositorio.

## 10. Prueba realizada

Se utilizó F-NCC/FTP como prueba controlada:

1. detener `inetd`;
2. F-NCC sigue ONLINE;
3. FTP 21 pasa a no disponible;
4. se crea `SERVICE_DOWN`;
5. la web muestra la incidencia;
6. al volver a iniciar `inetd`, se resuelve;
7. se calcula duración;
8. se genera alerta de recuperación.

Comandos:

```bash
sudo systemctl stop inetd
sudo ss -lntp | grep :21
sudo systemctl start inetd
```

> 📸 **EVIDENCIAS PENDIENTES — Incidencia y recuperación FTP (PT-028/PT-029/PT-030).**
>
> **Qué capturar (1):** panel mostrando F-NCC **ONLINE** pero servicio FTP 21 **NO DISPONIBLE**, con incidencia `SERVICE_DOWN` activa.
>
> **Archivo previsto:** `PT-029_Incidencia_FTP.png`.
>
> **Qué capturar (2):** panel o histórico de incidencias mostrando la **recuperación RESOLVED** de ese mismo evento tras restaurar `inetd.service`.
>
> **Archivo previsto:** `PT-030_Recuperacion_FTP.png`.
>
> **Estado:** pendiente de pruebas/capturas actuales; si hay histórico de una prueba ya realizada, se puede demostrar desde allí sin provocar otra caída innecesaria.


## 11. Diferencia entre incidencia y muestra

Una **muestra** es una medición individual del monitor.

Una **incidencia** es un problema confirmado tras aplicar la política de confirmación.

```text
FAIL -> FAIL -> INCIDENCIA OPEN
OK   -> OK   -> INCIDENCIA RESOLVED
```

## 12. Vista admin

`web_admin` dispone de una sección técnica con:

- frecuencia;
- confirmaciones;
- heartbeat;
- contexto previo/posterior;
- estado de email;
- últimas muestras relevantes.

## 13. Operación

```bash
systemctl status asix-monitor.timer --no-pager
systemctl list-timers --all | grep asix-monitor
sudo -u www-data php /var/www/html/bin/monitor-worker.php
```

## 14. Seguridad

Los logs y correos nunca deben incluir contraseñas, hashes ni App Passwords.
