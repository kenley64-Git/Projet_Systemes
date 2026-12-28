#!/bin/bash
# Module de conversion de masse (Projet 14)

echo ""
echo "--- CONVERSIONS DE MASSE ---"
echo "1. Grammes (g) -> Kilogrammes (kg)"
echo "2. Kilogrammes (kg) -> Grammes (g)"
echo "3. Kilogrammes (kg) -> Livres (lb)"
echo "4. Livres (lb) -> Kilogrammes (kg)"
read -p "Choisissez une conversion (1-4) : " choix_masse
read -p "Entrez la valeur à convertir : " valeur

case $choix_masse in
    1)
        res=$(echo "scale=4; $valeur / 1000" | bc)
        echo "Résultat : $valeur g = $res kg"
        ;;
    2)
        res=$(echo "scale=4; $valeur * 1000" | bc)
        echo "Résultat : $valeur kg = $res g"
        ;;
    3)
        res=$(echo "scale=4; $valeur * 2.20462" | bc)
        echo "Résultat : $valeur kg = $res lb"
        ;;
    4)
        res=$(echo "scale=4; $valeur / 2.20462" | bc)
        echo "Résultat : $valeur lb = $res kg"
        ;;
    *)
        echo "Erreur : option invalide."
        ;;
esac
