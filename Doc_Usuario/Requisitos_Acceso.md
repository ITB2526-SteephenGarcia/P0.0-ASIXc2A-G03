# Requisitos de acceso

## Red

El cliente debe pertenecer a la Intranet:

```text
192.168.20.0/24
```

Gateway y DNS:

```text
192.168.20.1
```

## Navegador

Firefox, Chrome o Edge actualizado.

## Aplicación

URL recomendada:

```text
https://w-ncc.asix3jyt.local/
```

El acceso HTTP se redirige automáticamente a HTTPS.

## Certificado

El cliente del laboratorio debe confiar en:

```text
ASIX G03 Internal CA
```

Solo se instala el certificado público de la CA. Nunca una clave privada.

## Credenciales

La aplicación usa los roles:

```text
lector
admin
```

Las credenciales reales no se documentan en GitHub.

## FTP

```text
192.168.10.20:21
f-ncc.asix3jyt.local
```

## Checklist

- [ ] IP válida de Intranet
- [ ] gateway 192.168.20.1
- [ ] DNS 192.168.20.1
- [ ] resolución de w-ncc.asix3jyt.local
- [ ] acceso TCP 443
- [ ] CA interna confiada
- [ ] credenciales válidas
