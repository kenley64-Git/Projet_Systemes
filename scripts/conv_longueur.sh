#!/bin/bash
# Module de conversion de longueur

echo ""
echo "--- CONVERSIONS DE LONGUEUR ---"
echo "1. Mètres (m) -> Kilomètres (km)"
echo "2. Kilomètres (km) -> Mètres (m)"
echo "3. Centimètres (cm) -> Mètres (m)"
echo "4. Mètres (m) -> Centimètres (cm)"
read -p "Choisissez une conversion (1-4) : " choix_long
read -p "Entrez la valeur à convertir : " valeur

case $choix_long in
    1)
        res=$(echo "scale=4; $valeur / 1000" | bc)
        echo "Résultat : $valeur m = $res km"
        ;;
    2)
        res=$(echo "scale=4; $valeur * 1000" | bc)
        echo "Résultat : $valeur km = $res m"
        ;;
    3)
        res=$(echo "scale=4; $valeur / 100" | bc)
        echo "Résultat : $valeur cm = $res m"
        ;;
    4)
        res=$(echo "scale=4; $valeur * 100" | bc)
        echo "Résultat : $valeur m = $res cm"
        ;;
    *)
        echo "Erreur : option invalide."
        ;;
esac
