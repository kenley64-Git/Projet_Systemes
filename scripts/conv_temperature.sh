#!/bin/bash
# Module de conversion de température (Celsius, Fahrenheit, Kelvin)

echo ""
echo "--- CONVERSIONS DE TEMPERATURE ---"
echo "1. Celsius (°C) -> Fahrenheit (°F)"
echo "2. Fahrenheit (°F) -> Celsius (°C)"
echo "3. Celsius (°C) -> Kelvin (K)"
echo "4. Kelvin (K) -> Celsius (°C)"
read -p "Choisissez une conversion (1-4) : " choix_temp

if [[ ! "$choix_temp" =~ ^[1-4]$ ]]; then
    echo "Erreur : veuillez choisir un numéro entre 1 et 4."
    exit 1
fi

read -p "Entrez la température à convertir : " valeur
valeur=${valeur//,/.}

if [[ ! "$valeur" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
    echo "Erreur : saisie incorrecte. Veuillez entrer un nombre valide."
    exit 1
fi

case $choix_temp in
    1)
        res=$(echo "scale=2; ($valeur * 9 / 5) + 32" | bc)
        echo "Résultat : $valeur °C = $res °F"
        ;;
    2)
        res=$(echo "scale=2; ($valeur - 32) * 5 / 9" | bc)
        echo "Résultat : $valeur °F = $res °C"
        ;;
    3)
        res=$(echo "scale=2; $valeur + 273.15" | bc)
        echo "Résultat : $valeur °C = $res K"
        ;;
    4)
        est_negatif=$(echo "$valeur < 0" | bc)
        if [ "$est_negatif" -eq 1 ]; then
            echo "Erreur : une température en Kelvin ne peut pas être négative."
            exit 1
        fi
        res=$(echo "scale=2; $valeur - 273.15" | bc)
        echo "Résultat : $valeur K = $res °C"
        ;;
esac
