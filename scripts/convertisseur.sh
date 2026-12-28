#!/bin/bash
# Script principal : Convertisseur d'unités mathématiques (Projet 14)

DOSSIER_SCRIPT="$(dirname "$0")"
source "$DOSSIER_SCRIPT/../configs/unites.conf"

afficher_menu() {
    echo ""
    echo "=============================================="
    echo "   CONVERTISSEUR D'UNITES MATHEMATIQUES"
    echo "=============================================="
    echo "1. Conversions de Longueur"
    echo "2. Conversions de Masse"
    echo "3. Conversions de Température"
    echo "4. Conversions de Temps"
    echo "0. Quitter le programme"
    echo "=============================================="
}

continuer="o"
while [[ "$continuer" == "o" || "$continuer" == "O" ]]; do
    afficher_menu
    read -p "Choisissez une catégorie (0-4) : " choix

    case $choix in
        1)
            if [ -f "$DOSSIER_SCRIPT/conv_longueur.sh" ]; then
                bash "$DOSSIER_SCRIPT/conv_longueur.sh"
            else
                echo "Module Longueur en cours de préparation..."
            fi
            ;;
        2)
            if [ -f "$DOSSIER_SCRIPT/conv_masse.sh" ]; then
                bash "$DOSSIER_SCRIPT/conv_masse.sh"
            else
                echo "Module Masse en cours de préparation..."
            fi
            ;;
        3)
            if [ -f "$DOSSIER_SCRIPT/conv_temperature.sh" ]; then
                bash "$DOSSIER_SCRIPT/conv_temperature.sh"
            else
                echo "Module Température en cours de préparation..."
            fi
            ;;
        4)
            if [ -f "$DOSSIER_SCRIPT/conv_temps.sh" ]; then
                bash "$DOSSIER_SCRIPT/conv_temps.sh"
            else
                echo "Module Temps en cours de préparation..."
            fi
            ;;
        0)
            echo "Fermeture du convertisseur. Au revoir !"
            exit 0
            ;;
        *)
            echo "Erreur : choix invalide. Veuillez entrer un chiffre entre 0 et 4."
            ;;
    esac

    echo ""
    read -p "Voulez-vous effectuer une autre conversion ? (o/n) : " continuer
done

echo "Fin du programme." 
