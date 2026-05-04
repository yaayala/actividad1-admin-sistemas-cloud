#!/bin/bash
# Script que identifica el tipo de fichero/directorio y ejecuta ls -l

# Verificar que se ha pasado exactamente un argumento, si no se pasa argumento se imprime un mensaje de uso.
if [[ $# -ne 1 ]]; then
    echo "Uso: $0 <ruta>"
    exit 1
fi

RUTA="$1"

# Verificar que la ruta existe
if [[ ! -e "$RUTA" ]]; then
    echo "Error: La ruta '$RUTA' no existe."
    exit 2
fi

# Identificar el tipo de fichero
if [[ -L "$RUTA" ]]; then
    echo "Tipo: Otro (enlace simbólico)"
elif [[ -f "$RUTA" ]]; then
    echo "Tipo: Fichero normal"
elif [[ -d "$RUTA" ]]; then
    echo "Tipo: Directorio"
else
    echo "Tipo: Otro (dispositivo, socket, etc.)"
fi

# Ejecutar ls en formato largo
echo ""
echo "--- ls -l '$RUTA' ---"
ls -l "$RUTA"
