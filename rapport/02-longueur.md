# 2. Module de conversion des unités de longueur

## 2.1. Formules mathématiques appliquées
Le script `scripts/conv_longueur.sh` permet de convertir les unités de longueur du système métrique entre les **centimètres (`cm`)**, les **mètres (`m`)** et les **kilomètres (`km`)** dans les deux sens (soit 6 conversions possibles). Comme le langage Bash ne gère nativement que les nombres entiers, toutes les opérations décimales sont confiées à l'outil **`bc`** (*Basic Calculator*) avec une précision de 4 à 5 chiffres après la virgule (`scale=4` ou `scale=5`) :
- **Mètres vers Kilomètres :** $\text{km} = \frac{\text{m}}{1000}$
- **Kilomètres vers Mètres :** $\text{m} = \text{km} \times 1000$
- **Centimètres vers Mètres :** $\text{m} = \frac{\text{cm}}{100}$
- **Mètres vers Centimètres :** $\text{cm} = \text{m} \times 100$
- **Centimètres vers Kilomètres :** $\text{km} = \frac{\text{cm}}{100000}$
- **Kilomètres vers Centimètres :** $\text{cm} = \text{km} \times 100000$

## 2.2. Gestion des erreurs et validation des saisies
Lors des tests du script sur Ubuntu, plusieurs sécurités ont été ajoutées avant d'exécuter les calculs :
1. **Contrôle du choix dans le menu :** Le programme vérifie que l'utilisateur a bien entré un chiffre entre `1` et `6`.
2. **Conversion automatique de la virgule en point :** Comme l'utilitaire `bc` exige un point (`.`) pour les nombres décimaux, le script remplace automatiquement toute virgule saisie (`valeur=${valeur//,/.}`) afin d'éviter une erreur de syntaxe.
3. **Blocage des textes et des valeurs négatives :** Une expression régulière vérifie que la valeur entrée est bien numérique, puis `bc` vérifie que la longueur n'est pas inférieure à zéro (`$valeur < 0`), car une distance physique ne peut pas être négative.
