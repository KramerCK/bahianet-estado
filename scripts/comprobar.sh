#!/usr/bin/env bash
set -eu

test -f sitio/index.html && test -s sitio/index.html || \
  { echo 'ERROR: sitio/index.html falta o está vacío.' >&2; exit 1; }

test -f sitio/estilos.css && test -s sitio/estilos.css || \
  { echo 'ERROR: sitio/estilos.css falta o está vacío.' >&2; exit 1; }

grep -Fq '<link rel="stylesheet" href="estilos.css">' sitio/index.html || \
  { echo 'ERROR: no se ha encontrado el texto esperado del enlace a estilos.css.' >&2; exit 1; }

echo 'OK: archivos con contenido y cadena esperada encontrada.'
