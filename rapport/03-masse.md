# 3. Module de conversion des unités de masse

## 3.1. Formules mathématiques utilisées
Le script `scripts/conv_masse.sh` permet de convertir les unités de masse courantes en utilisant l'utilitaire **`bc`** avec une précision de 4 chiffres après la virgule (`scale=4`) :
- **Grammes vers Kilogrammes :** kg = g / 1000
- **Kilogrammes vers Grammes :** g = kg * 1000
- **Kilogrammes vers Livres :** lb = kg * 2.20462
- **Livres vers Kilogrammes :** kg = lb / 2.20462

## 3.2. Gestion des erreurs et validation des saisies
1. **Contrôle du format numérique :** conversion de la virgule (`,`) en point (`.`) pour `bc`, puis vérification par expression régulière.
2. **Interdiction des valeurs négatives :** blocage via `bc` (`valeur < 0`) avec message d'avertissement.
