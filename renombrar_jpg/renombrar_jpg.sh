#!/bin/bash
# Renombra todos los ficheros JPG del directorio actual añadiendo prefijo de fecha

FECHA=$(date +%Y%m%d)  # Obtener fecha actual en formato AAAAMMDD

# Buscar ficheros .jpg en el directorio actual (sin entrar en subdirectorios)
for FICHERO in *.jpg; do

    # Evitar error si no existe ningún fichero .jpg
    [[ -f "$FICHERO" ]] || { echo "No se encontraron ficheros JPG."; exit 0; }

    NUEVO="${FECHA}-${FICHERO}"  # Construir el nuevo nombre con el prefijo de fecha
    mv "$FICHERO" "$NUEVO"       # Renombrar el fichero
    echo "✔ '$FICHERO' → '$NUEVO'"
done
