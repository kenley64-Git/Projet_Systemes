#!/bin/bash
# Module de conversion de température (Projet 14)

echo ""
echo "--- CONVERSIONS DE TEMPERATURE ---"
echo "1. Celsius (°C) -> Fahrenheit (°F)"
echo "2. Fahrenheit (°F) -> Celsius (°C)"
read -p "Choisissez une conversion (1-2) : " choix_temp
read -p "Entrez la température à convertir : " valeur

case $choix_temp in
    1)
        res=$(echo "scale=2; ($valeur * 9 / 5) + 32" | bc)
        echo "Résultat : $valeur °C = $res °F"
        ;;
    2)
        res=$(echo "scale=2; ($valeur - 32) * 5 / 9" | bc)
        echo "Résultat : $valeur °F = $res °C"
        ;;
    *)
        echo "Erreur : option invalide."
        ;;
esac
