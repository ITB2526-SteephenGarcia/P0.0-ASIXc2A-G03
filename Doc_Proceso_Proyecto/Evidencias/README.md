# Evidencias esenciales — ASIX G03

> **Criterio de documentación:** primero la explicación técnica, después una **📸 Evidencia pendiente** solo cuando una captura real demuestre algo importante. **El profesor verá la imagen dentro del documento donde se explica el servicio**, no solamente en esta carpeta.

## Cómo funciona

- Los documentos de [Administrador](../../Doc_Administrador/README.md) y el [Manual de uso](../../Doc_Usuario/Manual_Uso.md) contienen los avisos de evidencia contextual.
- Los archivos PNG se guardan una sola vez en [Capturas](./Capturas/).
- Al recibir cada captura, se verifica que realmente demuestre el resultado y que no contenga secretos.
- Después se reemplaza el aviso por una imagen incrustada, un pie de foto y una indicación de prueba validada.
- **No se marcan pruebas como validadas ni se crean enlaces a imágenes que todavía no existen.**

## Capturas seleccionadas: útiles, sin relleno

| Prioridad | Archivo propuesto | Qué demuestra | Dónde se integrará | Estado |
|---|---|---|---|---|
| Alta | `PT-007_DNS_Windows.png` | DNS del cliente = R-NCC y resolución correcta de W-NCC | [R-NCC](../../Doc_Administrador/R-NCC.md) | 📸 Pendiente |
| Alta | `PT-013_HTTPS_Firefox.png` | HTTPS real y certificado confiado | [HTTPS/TLS](../../Doc_Administrador/HTTPS-TLS.md) | 📸 Pendiente |
| Alta | `PT-016_Acceso_403.png` | Un lector no puede acceder a ruta admin | [Manual de uso](../../Doc_Usuario/Manual_Uso.md) | 📸 Pendiente |
| Alta | `PT-018_CRUD_Admin.png` | Función administrativa y modificación de prueba | [W-NCC](../../Doc_Administrador/W-NCC.md) | 📸 Pendiente |
| Alta | `PT-026_Auditoria_Update.png` | Registro de UPDATE con antes/después | [W-NCC](../../Doc_Administrador/W-NCC.md) | 📸 Pendiente |
| Alta | `PT-033_Panel_Monitor_HTTPS.png` | Estado de máquinas y W-NCC HTTPS/443 | [Monitorización](../../Doc_Administrador/Monitorizacion.md) | 📸 Pendiente |
| Alta | `PT-029_Incidencia_FTP.png` | F-NCC ONLINE pero FTP 21 caído, SERVICE_DOWN | [Incidencias](../../Doc_Administrador/Incidencias.md) | 📸 Pendiente |
| Alta | `PT-030_Recuperacion_FTP.png` | La incidencia FTP aparece RESUELTA | [Incidencias](../../Doc_Administrador/Incidencias.md) | 📸 Pendiente |
| Alta | `PT-020_MySQL_Backend.png` | W-NCC consulta MySQL por red backend | [B-NCC](../../Doc_Administrador/B-NCC.md) | 📸 Pendiente |
| Complementaria | `ARQ-01_Backend_Privado.png` | W-NCC tiene DMZ/backend y B-NCC solo backend | [Arquitectura](../../Doc_Administrador/Arquitectura.md) | 📸 Pendiente |
| Complementaria | `PT-009_Firewall_RNCC.png` | Forwarding restringido de Intranet a DMZ | [Seguridad y firewall](../../Doc_Administrador/Seguridad-Firewall.md) | 📸 Pendiente |
| Complementaria | `PT-027_Timer_Monitor.png` | Timer systemd real, independiente del navegador | [Monitorización](../../Doc_Administrador/Monitorizacion.md) | 📸 Pendiente |
| Complementaria | `PT-023_Transferencia_FTP.png` | Transferencia FTP de un archivo de prueba | [F-NCC](../../Doc_Administrador/F-NCC.md) | 📸 Pendiente |

**Importante:** una captura puede justificar varios casos del [Juego de pruebas](../Juego_de_Pruebas.md). No hace falta duplicarla.

## ¿Y los huecos del Sprint 1 y Sprint 2?

Los sprints antiguos se conservan como **cronología histórica del trabajo**. En algunos se dejaron notas del tipo «📷 Añadir captura» que no se llegaron a completar en aquella fecha.

**No vamos a hacer capturas nuevas fingiendo que son de octubre o noviembre.** No es necesario volver a fotografiar pings, primeras instalaciones de NGINX o configuraciones provisionales que ya han evolucionado.

En su lugar, las comprobaciones **actuales** se integran en la documentación técnica vigente, con su fecha real. Si alguna evidencia histórica auténtica se conserva y resulta relevante, podrá adjuntarse como tal.

## Procedimiento para cada captura

1. Abrir el apartado que contiene `📸 EVIDENCIA PENDIENTE`.
2. Repetir **solo la prueba relevante** sin realizar cambios destructivos.
3. Enviar la captura para comprobar su contenido.
4. Subir el PNG a [Capturas](./Capturas/) con el nombre acordado.
5. Sustituir en el documento el aviso por `![Descripción de lo demostrado](../Doc_Proceso_Proyecto/Evidencias/Capturas/NOMBRE.png)` o por la ruta relativa que corresponda.
6. Añadir debajo: fecha, equipo, resultado real y casos de prueba relacionados.
7. Actualizar el estado de esta tabla a **✅ VALIDADA**.

## Seguridad

No subir contraseñas, tokens, cookies de sesión, claves privadas, credenciales MySQL, App Password SMTP, datos personales ni dumps. Recortar o censurar antes de subir. No alterar resultados de consola ni crear evidencias ficticias.

Para demostrar una caída controlada de FTP, preferir una incidencia ya registrada si sirve; si se repite, restaurar `inetd.service` y comprobar que el puerto 21 queda accesible.

## Estado

**Documentación preparada para incorporar evidencias actuales una a una. Ninguna de las capturas de esta tabla se marca como validada sin archivo real verificado.**
