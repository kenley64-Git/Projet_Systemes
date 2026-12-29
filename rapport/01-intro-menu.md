# 1. Présentation du projet et architecture du menu principal

## 1.1. Objectif du projet
L'objectif de ce projet est de concevoir un programme interactif en langage **Bash** sous Linux (Ubuntu) permettant d'effectuer des conversions d'unités mathématiques courantes (longueur, masse, température et temps). Pour garantir la précision des résultats avec des nombres décimaux (à virgule), le script s'appuie sur l'utilitaire en ligne de commande **`bc`** (*Basic Calculator*).

## 1.2. Architecture modulaire du code
Afin de permettre un travail collaboratif efficace sur GitHub sans conflits entre les membres du groupe, le projet est structuré en fichiers indépendants :
- `configs/unites.conf` : centralise les constantes mathématiques et facteurs de conversion utilisés par le système.
- `scripts/convertisseur.sh` : point d'entrée principal qui affiche le menu interactif et appelle le module demandé.
- `scripts/conv_longueur.sh`, `scripts/conv_masse.sh`, `scripts/conv_temperature.sh` et `scripts/conv_temps.sh` : modules spécialisés pour chaque type d'unité.

## 1.3. Fonctionnement de la boucle d'enchaînement
Le script principal utilise une boucle `while` associée à une structure conditionnelle `case` :
1. L'utilisateur choisit une catégorie entre `1` et `4` (ou `0` pour quitter).
2. Le programme vérifie la présence du script correspondant avant de l'exécuter.
3. En cas de saisie incorrecte (chiffre hors limite ou lettre), un message d'erreur clair s'affiche sans bloquer le programme.
4. À la fin de chaque opération, la question *« Voulez-vous effectuer une autre conversion ? (o/n) »* permet d'enchaîner plusieurs calculs successifs.
