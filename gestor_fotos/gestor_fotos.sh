#!/bin/bash
# Script que copia archivos JPG/JPEG a ~/fotos según su extensión

DESTINO="$HOME/fotos"  # Carpeta destino donde se copiarán las fotos

# Verificar que se ha pasado exactamente un argumento, si no se pasa argumento se imprime un mensaje de uso.
if [[ $# -ne 1 ]]; then
    echo "Uso: $0 <archivo>"
    exit 1
fi

ARCHIVO="$1"  # Guardar el argumento que en este caso es el archivo a procesar y lo guardamos en la variable ARCHIVO

# Comprobar si el archivo tiene extensión .jpg o .jpeg
if [[ "$ARCHIVO" =~ \.(jpg|jpeg)$ ]]; then
    mkdir -p "$DESTINO"          # Crear la carpeta destino si no existe
    cp "$ARCHIVO" "$DESTINO/"    # Copiar el archivo a ~/fotos
    echo "✔ Archivo '$ARCHIVO' copiado en '$DESTINO'."
else
    echo "⚠ Formato no soportado. Solo se procesan archivos JPG/JPEG."
    exit 2
fi
