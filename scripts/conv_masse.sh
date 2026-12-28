#!/bin/bash
# Module de conversion de masse avec validation des entrées (Projet 14)

echo ""
echo "--- CONVERSIONS DE MASSE ---"
echo "1. Grammes (g) -> Kilogrammes (kg)"
echo "2. Kilogrammes (kg) -> Grammes (g)"
echo "3. Kilogrammes (kg) -> Livres (lb)"
echo "4. Livres (lb) -> Kilogrammes (kg)"
read -p "Choisissez une conversion (1-4) : " choix_masse

if [[ ! "$choix_masse" =~ ^[1-4]$ ]]; then
    echo "Erreur : veuillez choisir un numéro entre 1 et 4."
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
    echo "Erreur : une masse ne peut pas être négative."
    exit 1
fi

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
esac
