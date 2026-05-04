#!/bin/bash
# Script que copia un archivo sobre otro

# Verificar que se reciben exactamente dos parámetros
if [[ $# -ne 2 ]]; then
    echo "Error: se requieren exactamente 2 parámetros."
    echo "Uso: $0 <origen> <destino>"
    exit 1
fi

ORIGEN="$1"   # Archivo a copiar
DESTINO="$2"  # Archivo destino

# Verificar que el archivo origen existe
if [[ ! -f "$ORIGEN" ]]; then
    echo "Error: el archivo '$ORIGEN' no existe."
    exit 2
fi

cp "$ORIGEN" "$DESTINO"
echo "✔ '$ORIGEN' copiado sobre '$DESTINO'."
