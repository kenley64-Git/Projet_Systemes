#!/bin/bash
# Module de conversion de longueur

echo ""
echo "--- CONVERSIONS DE LONGUEUR ---"
echo "1. Mètres (m) -> Kilomètres (km)"
echo "2. Kilomètres (km) -> Mètres (m)"
echo "3. Centimètres (cm) -> Mètres (m)"
echo "4. Mètres (m) -> Centimètres (cm)"
echo "5. Centimètres (cm) -> Kilomètres (km)"
echo "6. Kilomètres (km) -> Centimètres (cm)"
read -p "Choisissez une conversion (1-6) : " choix_long

if [[ ! "$choix_long" =~ ^[1-6]$ ]]; then
    echo "Erreur : veuillez choisir un numéro entre 1 et 6."
    exit 1
fi

read -p "Entrez la valeur à convertir : " valeur
valeur=${valeur//,/.}

if [[ ! "$valeur" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
    echo "Erreur : saisie incorrecte. Veuillez entrer un nombre valide."
    exit 1
fi

est_negatif=$(echo "$valeur < 0" | bc)
if [ "$est_negatif" -eq 1 ]; then
    echo "Erreur : une longueur ne peut pas être négative."
    exit 1
fi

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
    5)
        res=$(echo "scale=5; $valeur / 100000" | bc)
        echo "Résultat : $valeur cm = $res km"
        ;;
    6)
        res=$(echo "scale=4; $valeur * 100000" | bc)
        echo "Résultat : $valeur km = $res cm"
        ;;
esac
