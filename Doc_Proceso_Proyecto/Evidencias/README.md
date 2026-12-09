# Evidencias del juego de pruebas — ASIX G03

Esta carpeta reúne **capturas reales** de pruebas de la infraestructura. **La documentación original de cada sprint es el primer lugar donde debe aparecer su evidencia.** Las imágenes se almacenan aquí y se insertan en el apartado correspondiente de los archivos `Sprint.*.md` mediante enlaces relativos. El listado de casos y resultados esperados está en [Juego_de_Pruebas.md](../Juego_de_Pruebas.md). Cada captura debe corresponder al resultado realmente observado, sin afirmar que una prueba se ha validado si aún no está ejecutada.

## Cómo usarla

1. Ejecutar una prueba siguiendo el juego de pruebas.
2. Capturar únicamente la información necesaria para demostrar el resultado.
3. Guardar PNG con nombre `PT-XXX_Descripcion.png` y subirlo a [Capturas](./Capturas/).
4. **Insertar la captura en el apartado que ya la solicita dentro del sprint correspondiente.** Añadir un pie de imagen con la fecha real de la captura y aclarar si es una verificación posterior de un trabajo histórico.
5. Actualizar este índice con **enlace relativo a la imagen**, fecha, resultado observado y estado.
6. Marcar **VALIDADA** solo después de comprobar el resultado. Si falla, marcar **INCIDENCIA** y describir qué ocurrió.

## Huecos identificados en la documentación histórica

- [Sprint 1 · 07/10](../Sprint.1_07_10_26.md): capturas de la planificación inicial de ProofHub.
- [Sprint 1 · 14/10](../Sprint.1_14_10_26.md): estado de las tareas en ProofHub.
- [Sprint 1 · 20/10](../Sprint.1_20_10_26.md): interfaz DMZ, SSH, ProofHub y conectividad.
- [Sprint 1 · 21/10](../Sprint.1_21_10_26.md): ping, estado de NGINX, web y tareas.
- [Sprint 1 · MVP 27/10](../Sprint.1_27_10_26_mvp.md): R-NCC `ip a`, clientes, SSH, NGINX, web y consultas MySQL.
- [Sprint 2 · 28/10](../Sprint.2_28_10_26.md): estructura del repo, commits y arquitectura.
- [Sprint 2 · 23/11](../Sprint.2_23_11_26.md): pruebas de servicios, DHCP/DNS y negativas.

Estas referencias son **lugares donde falta incorporar la captura**, no pruebas ya validadas. Si no existe una captura del día histórico, se puede añadir una comprobación actual claramente fechada, **sin presentarla como evidencia tomada en el sprint antiguo**.

## Evidencias prioritarias para la defensa

| Prueba | Qué hay que demostrar | Archivo propuesto | Estado |
|---|---|---|---|
| PT-007 / PT-034 — DNS | Windows utiliza DNS de R-NCC y resuelve W-NCC a 192.168.10.10 | `PT-007_DNS_Windows.png` | Pendiente de captura |
| PT-013 — HTTPS | Firefox accede a W-NCC sin advertencia de certificado | `PT-013_HTTPS_Firefox.png` | Pendiente de captura |
| PT-012 — HTTP→HTTPS | HTTP 80 redirige mediante 301 a HTTPS 443 | `PT-012_Redireccion_HTTPS.png` | Pendiente de captura |
| PT-015 — Rol lector | Listado disponible, sin opciones CRUD administrativas | `PT-015_Rol_Lector.png` | Pendiente de captura |
| PT-016 — Control de permisos | Lector recibe 403 en ruta administrativa | `PT-016_Acceso_403.png` | Pendiente de captura |
| PT-017 — Rol admin | Herramientas de administración visibles | `PT-017_Rol_Admin.png` | Pendiente de captura |
| PT-018 — CRUD | Crear, modificar y borrar registro temporal con resultados comprobables | `PT-018_CRUD.png` | Pendiente de captura |
| PT-025 — Auditoría login | Login correcto e incorrecto reflejados en auditoría | `PT-025_Auditoria_Login.png` | Pendiente de captura |
| PT-026 — Auditoría UPDATE | Comparación de cambios anterior/posterior | `PT-026_Auditoria_Update.png` | Pendiente de captura |
| PT-027 / PT-033 — Monitorización | Timer activo y W-NCC HTTPS 443 disponible en panel | `PT-033_Monitor_HTTPS.png` | Pendiente de captura |
| PT-028 / PT-029 — Caída FTP | F-NCC online, FTP 21 no disponible e incidencia activa | `PT-029_Incidencia_FTP.png` | Pendiente de captura |
| PT-030 — Recuperación | Incidencia FTP resuelta tras recuperar inetd | `PT-030_Recuperacion_FTP.png` | Pendiente de captura |
| PT-031 — Email | Notificación de caída/recuperación sin mostrar correo privado | `PT-031_Alerta_Email.png` | Pendiente de captura |
| PT-020 — MySQL/backend | Conectividad W-NCC→B-NCC y datos de equipaments | `PT-020_MySQL_Backend.png` | Pendiente de captura |
| PT-022 / PT-023 — FTP cliente | Prueba del puerto 21 y transferencia real de archivos | `PT-023_Transferencia_FTP.png` | Pendiente de captura |
| PT-009 — Firewall | Reglas relevantes UFW/forwarding | `PT-009_Firewall_RNCC.png` | Pendiente de captura |

**Nota:** una captura puede servir a varios casos, pero debe explicar claramente qué demuestra. No hace falta duplicar imágenes idénticas.

## Ficha de verificación para cada evidencia

Al subir cada imagen, registrar bajo la tabla o en el commit:

- **ID y prueba:** p. ej., PT-007, DNS.
- **Fecha y origen:** Windows, R-NCC, W-NCC, B-NCC o F-NCC.
- **Resultado esperado:** valor o estado que debe obtenerse.
- **Resultado observado:** salida real comprobada.
- **Estado:** VALIDADA / INCIDENCIA / PENDIENTE.
- **Archivo:** enlace relativo como `[Ver captura](./Capturas/PT-007_DNS_Windows.png)`.

## Reglas de seguridad

No publicar contraseñas, App Password SMTP, claves privadas, tokens, cookies de sesión, hashes sensibles, dumps con datos personales o capturas de configuraciones con secretos. Recortar o censurar **antes** de subir y comprobar la versión final. Nunca fingir un resultado editando la salida de una consola.

Para pruebas de caída/recuperación (FTP) usar una ventana controlada, dejar `inetd.service` de nuevo activo y comprobar la recuperación. Para CRUD usar registros de prueba y evitar datos reales.

## Estado

**Índice creado el 09/12/2026. Capturas por incorporar y validar, una a una.**
