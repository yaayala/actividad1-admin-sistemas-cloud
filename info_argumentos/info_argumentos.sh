#!/bin/bash
# Script que muestra información sobre los argumentos recibidos

echo "Nombre del script: $0"       # Nombre del script en ejecución
echo "Número de argumentos: $#"    # Total de argumentos pasados
echo "Primer y segundo argumento: $1 $2"  # Ambos en la misma línea

# Si hay más de dos argumentos, imprimir cada uno a partir del tercero
if [[ $# -gt 2 ]]; then
    echo "Argumentos a partir del tercero:"
    for ARG in "${@:3}"; do        # Iterar desde el tercer argumento en adelante
        echo "  $ARG"
    done
fi
