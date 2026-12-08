# Checklist de demo — 09/12/2026

## Antes de presentar

### Máquinas

- [ ] R-NCC encendido
- [ ] W-NCC encendido
- [ ] B-NCC encendido
- [ ] F-NCC encendido
- [ ] Windows encendido
- [ ] Linux encendido si se va a mostrar

### R-NCC

- [ ] BIND9 activo
- [ ] DHCP activo
- [ ] UFW activo
- [ ] IPv4 forwarding = 1
- [ ] forwarding 443 presente

### W-NCC

- [ ] NGINX activo
- [ ] PHP-FPM activo
- [ ] 80 escuchando
- [ ] 443 escuchando
- [ ] timer de monitorización activo

Comandos:

```bash
sudo nginx -t
sudo ss -lntp | grep -E ':80|:443'
systemctl status asix-monitor.timer --no-pager
```

### B-NCC

- [ ] MySQL activo
- [ ] 3306 escuchando

### F-NCC

- [ ] `inetd.service` activo
- [ ] puerto 21 escuchando

```bash
sudo systemctl status inetd
sudo ss -lntp | grep :21
```

### Windows

- [ ] IP de Intranet
- [ ] gateway 192.168.20.1
- [ ] DNS 192.168.20.1
- [ ] W-NCC resuelve
- [ ] TCP 443 True
- [ ] Firefox confía en la CA

```powershell
nslookup w-ncc.asix3jyt.local
Test-NetConnection 192.168.10.10 -Port 443
```

### Web

- [ ] login carga
- [ ] lector funciona
- [ ] admin funciona
- [ ] equipamientos carga
- [ ] auditoría carga
- [ ] monitorización carga
- [ ] W-NCC aparece como HTTPS 443 disponible

### Incidencias

Antes de empezar la demo:

- [ ] no dejar una incidencia accidental de FTP abierta
- [ ] revisar si Linux está apagado y genera alerta
- [ ] comprobar que el contador de activas tenga sentido

### Navegador

Preparar pestañas:

1. Dashboard
2. Equipamientos
3. Monitorización
4. Auditoría
5. GitHub README
6. Arquitectura
7. Juego de pruebas

### Seguridad visual

- [ ] no abrir `mail.php`
- [ ] no abrir archivos con passwords
- [ ] no mostrar App Password
- [ ] no mostrar contraseñas durante FTP/login
- [ ] no mostrar claves privadas

## Demo controlada de FTP

Solo si se quiere demostrar monitorización en vivo:

```bash
sudo systemctl stop inetd
```

y al terminar, **siempre**:

```bash
sudo systemctl start inetd
sudo ss -lntp | grep :21
```

## Plan B

Si una máquina falla durante la defensa:

1. no improvisar cambios de red;
2. enseñar histórico de incidencias;
3. enseñar documentación y evidencias;
4. explicar cómo lo detecta el monitor;
5. recuperar el servicio solo si es una acción conocida.

## Última comprobación

- [ ] GitHub actualizado
- [ ] ProofHub actualizado
- [ ] README abre correctamente
- [ ] ninguna credencial visible
- [ ] capturas/evidencias accesibles
