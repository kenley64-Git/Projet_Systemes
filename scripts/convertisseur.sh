# Script principal : Convertisseur d'unités mathématiques (Projet 14)

source "$(dirname "$0")/../configs/unites.conf"

afficher_menu() {
    echo "=============================================="
    echo "   CONVERTISSEUR D'UNITES MATHEMATIQUES"
    echo "=============================================="
    echo "1. Longueur (Mètres <-> Kilomètres, cm <-> m)"
    echo "2. Masse (Grammes <-> Kilogrammes, kg <-> lb)"
    echo "3. Température (Celsius <-> Fahrenheit / Kelvin)"
    echo "4. Temps (Secondes <-> Minutes <-> Heures)"
    echo "0. Quitter"
    echo "=============================================="
}
afficher_menu
