#!/bin/bash

# Module de conversion de temps avec validation des entrées (Projet 14)


echo ""

echo "--- CONVERSIONS DE TEMPS ---"

echo "1. Secondes (s) -> Minutes (min)"

echo "2. Minutes (min) -> Secondes (s)"

echo "3. Minutes (min) -> Heures (h)"

echo "4. Heures (h) -> Minutes (min)"

echo "5. Secondes (s) -> Heures (h)"

echo "6. Heures (h) -> Secondes (s)"

read -p "Choisissez une conversion (1-6) : " choix_temps


if [[ ! "$choix_temps" =~ ^[1-6]$ ]]; then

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

echo "Erreur : une durée ne peut pas être négative."

exit 1

fi


case $choix_temps in

1)

res=$(echo "scale=4; $valeur / 60" | bc)

echo "Résultat : $valeur s = $res min"

;;

2)

res=$(echo "scale=4; $valeur * 60" | bc)

echo "Résultat : $valeur min = $res s"

;;

3)

res=$(echo "scale=4; $valeur / 60" | bc)

echo "Résultat : $valeur min = $res h"

;;

4)

res=$(echo "scale=4; $valeur * 60" | bc)

echo "Résultat : $valeur h = $res min"

;;

5)

res=$(echo "scale=4; $valeur / 3600" | bc)

echo "Résultat : $valeur s = $res h"

;;

6)

res=$(echo "scale=4; $valeur * 3600" | bc)

echo "Résultat : $valeur h = $res s"

;;

esac
