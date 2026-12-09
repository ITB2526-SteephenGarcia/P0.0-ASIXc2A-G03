# Manual de uso

## 1. Acceso

La aplicación se utiliza desde la Intranet mediante:

```text
https://w-ncc.asix3jyt.local/
```

El acceso por HTTP se redirige automáticamente a HTTPS.

El equipo debe utilizar R-NCC (`192.168.20.1`) como gateway y DNS.

## 2. Inicio de sesión

Introduce usuario y contraseña. La aplicación crea una sesión si las credenciales son válidas.

Roles:

```text
lector
admin
```

## 3. Lector

Puede:

- consultar equipamientos;
- usar paginación;
- consultar el estado general permitido;
- cerrar sesión.

No puede crear, editar ni eliminar.

## 4. Administrador

Puede además:

- crear;
- editar;
- eliminar;
- consultar auditoría;
- consultar información técnica avanzada de monitorización.

## 5. Dashboard

Muestra:

- equipamientos únicos;
- filas MySQL;
- usuario;
- backend;
- estado rápido de máquinas.

## 6. Equipamientos

La base contiene 889 filas y aproximadamente 622 `register_id` distintos. La interfaz muestra una vista compacta y paginada.

## 7. CRUD

Las operaciones de escritura requieren rol admin.

La aplicación protege también las URLs del servidor. Un lector que intente acceder directamente a una ruta administrativa recibe HTTP 403.

> 📸 **EVIDENCIA PENDIENTE — Restricción real del rol lector (PT-015/PT-016).**
>
> **Qué capturar:** una URL administrativa abierta con sesión de lector que devuelva **403 Forbidden**. Debe quedar claro que el servidor deniega el acceso, no solo que se oculta el botón de edición. No mostrar contraseñas.
>
> **Archivo previsto:** `PT-016_Acceso_403.png`. **Estado:** pendiente de evidencia actual.


## 8. Monitorización

La pantalla de monitorización muestra:

- máquinas ONLINE/OFFLINE;
- latencia;
- DNS 53;
- HTTPS 443;
- MySQL 3306;
- FTP 21;
- incidencias activas y resueltas.

La información se actualiza automáticamente.

El administrador puede ver además el motor y las últimas muestras técnicas.

## 9. Auditoría

Solo el administrador accede a la vista de auditoría. Puede consultar eventos de login y operaciones CRUD.

## 10. Logout

Utiliza la opción **Cerrar sesión**. Después no se puede volver a páginas protegidas sin autenticarse.

## 11. HTTPS y certificado

En los clientes del laboratorio se instala la CA interna del proyecto para confiar en el certificado.

Si aparece un error de certificado, no se debe ignorar permanentemente: comunicarlo al administrador.

## 12. Buenas prácticas

- no compartir credenciales;
- cerrar sesión;
- no usar una cuenta admin para tareas innecesarias;
- revisar los datos antes de modificar;
- informar de alertas o errores.

## 13. Problemas

Consulta [Problemas frecuentes](./Problemas_Frecuentes.md).
