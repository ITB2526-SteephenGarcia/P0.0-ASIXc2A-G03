# Scripts auxiliares

Scripts de validación y mantenimiento seguro.

## `comprobaciones_linux.sh`

Comprobaciones de solo lectura desde un cliente Linux:

- interfaces;
- rutas;
- gateway R-NCC;
- DNS interno;
- W-NCC HTTPS 443;
- validación del certificado si la CA está instalada;
- F-NCC FTP 21.

Estos scripts ayudan a repetir comprobaciones, pero la evidencia académica debe conservar resultados/capturas reales cuando corresponda.

No contienen credenciales ni secretos.
