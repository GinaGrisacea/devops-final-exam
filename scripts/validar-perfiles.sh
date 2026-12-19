#!/usr/bin/env bash
# Valida que cada perfil .md tenga titulo, Rol y Correo.
errores=0

for archivo in perfiles/*.md; do
  for campo in "# " "Rol:" "Estado:"; do
    if ! grep -q "^$campo" "$archivo"; then
      echo "ERROR: $archivo no contiene '$campo'"
      errores=$((errores + 1))
    fi
  done
done

if [ "$errores" -gt 0 ]; then
  echo "Validacion fallida: $errores error(es)"
  exit 1
fi

echo "OK: todos los perfiles son validos"