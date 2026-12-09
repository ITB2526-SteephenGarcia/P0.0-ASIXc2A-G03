# Monitorización

## Objetivo

W-NCC supervisa automáticamente la infraestructura sin depender de que un navegador esté abierto.

## Componentes

```text
/var/www/html/includes/monitor_engine.php
/var/www/html/includes/monitor_mail.php
/var/www/html/bin/monitor-worker.php
/var/www/html/api/status.php
/var/www/html/api/incidents.php
/var/www/html/api/monitor-history.php
/var/www/html/monitoring.php
/var/www/html/assets/js/app.js
```

Persistencia:

```text
monitoring_history
incidents
/var/lib/asix-monitor/state.json
```

## Timer

```text
asix-monitor.timer
OnBootSec=10s
OnUnitActiveSec=5s
AccuracySec=1s
```

El servicio ejecuta el worker como `www-data`.

> 📸 **EVIDENCIA PENDIENTE — Monitorización independiente del navegador (PT-027).**
>
> **Qué capturar:** estado de `asix-monitor.timer` activo junto a su próxima ejecución mediante `systemctl list-timers`. Esta captura demuestra la automatización real mediante systemd.
>
> **Archivo previsto:** `PT-027_Timer_Monitor.png`. **Estado:** pendiente de evidencia actual.
<img width="960" height="951" alt="imatge" src="https://github.com/user-attachments/assets/7cf2cc47-cecf-4cab-a5cb-1bc95471cb17" />


## Equipos supervisados

| Equipo | IP | Servicio |
|---|---|---|
| R-NCC | 192.168.20.1 | DNS 53 |
| W-NCC | 192.168.10.10 | HTTPS 443 |
| B-NCC | 192.168.30.10 | MySQL 3306 |
| F-NCC | 192.168.10.20 | FTP 21 |
| Windows | 192.168.20.100 | conectividad |
| Linux | 192.168.20.20 | conectividad |

## Política anti falsos positivos

```text
FAIL + FAIL -> DOWN confirmado
OK + OK     -> RECOVERED confirmado
```

Un único fallo no genera una incidencia.

## Histórico optimizado

No se persiste un registro cada 5 s indefinidamente.

- heartbeat: cada 5 min;
- buffer previo: 5 muestras;
- evento;
- contexto posterior: 5 muestras.

El estado operativo intermedio se conserva temporalmente en `state.json`.

## Incidencias

Tipos:

- `MACHINE_DOWN`
- `SERVICE_DOWN`

Estados:

- `OPEN`
- `RESOLVED`

La duración se calcula al recuperar el servicio.

## Email

PHPMailer usa SMTP con STARTTLS. La configuración reside fuera del webroot y no se versiona.

El email se envía únicamente al crear o resolver una incidencia.

## Frontend

La página actualiza cada 5 s:

- tarjetas;
- latencia;
- servicios;
- incidencias;
- muestras recientes.

Las nuevas muestras del panel admin se incorporan mediante JavaScript con una animación visual discreta.

> 📸 **EVIDENCIA PENDIENTE — Panel de disponibilidad (PT-032/PT-033).**
>
> **Qué capturar:** `https://w-ncc.asix3jyt.local/monitoring.php` con las tarjetas de estado, **W-NCC HTTPS (443)** y el histórico técnico. Una sola imagen bien encuadrada puede justificar varios casos de prueba.
>
> **Archivo previsto:** `PT-033_Panel_Monitor_HTTPS.png`. **Estado:** pendiente de evidencia actual.


## Prueba controlada

F-NCC permite demostrar un fallo de servicio sin apagar la máquina:

```bash
sudo systemctl stop inetd
```

El resultado esperado es F-NCC ONLINE con FTP no disponible. Para recuperar:

```bash
sudo systemctl start inetd
```

## Comprobaciones

```bash
systemctl status asix-monitor.timer --no-pager
systemctl list-timers --all | grep asix-monitor
sudo -u www-data php /var/www/html/bin/monitor-worker.php
```

## Seguridad

- no registrar secretos;
- el fallo de email no debe parar la supervisión;
- el lector no visualiza la sección técnica admin;
- la información de auditoría y monitorización avanzada requiere rol administrativo.
