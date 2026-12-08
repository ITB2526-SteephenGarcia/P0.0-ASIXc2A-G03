#!/usr/bin/env bash

# P.0-ASIXc2A-G03
# Comprobaciones de solo lectura para un cliente Linux de Intranet.

echo "=== Interfaces ==="
ip -brief address

echo
echo "=== Rutas ==="
ip route

echo
echo "=== Gateway / DNS R-NCC ==="
ping -c 3 192.168.20.1 || true

echo
echo "=== DNS interno ==="
if command -v getent >/dev/null 2>&1; then
  getent hosts w-ncc.asix3jyt.local || true
  getent hosts f-ncc.asix3jyt.local || true
fi

if command -v nslookup >/dev/null 2>&1; then
  nslookup w-ncc.asix3jyt.local 192.168.20.1 || true
fi

echo
echo "=== W-NCC HTTPS 443 ==="
if command -v nc >/dev/null 2>&1; then
  nc -zv -w 5 192.168.10.10 443 || true
fi

if command -v curl >/dev/null 2>&1; then
  curl -I --max-time 5 https://w-ncc.asix3jyt.local/ ||     echo "HTTPS no validado: revisar red/DNS/CA interna"
else
  echo "curl no está instalado"
fi

echo
echo "=== F-NCC FTP 21 ==="
if command -v nc >/dev/null 2>&1; then
  nc -zv -w 5 192.168.10.20 21 || true
else
  echo "nc no está instalado"
fi

echo
echo "=== Fin de comprobaciones ==="
