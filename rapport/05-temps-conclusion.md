# 5. Module de conversion des unités de temps, analyse et conclusion


## 5.1. Formules mathématiques de conversion du temps

Le script `scripts/conv_temps.sh` effectue les conversions entre les secondes (`s`), les minutes (`min`) et les heures (`h`) grâce à l'utilitaire **`bc`** (`scale=4`) :

    **Secondes vers Minutes :** $\text{min} = \frac{\text{s}}{60}$
    **Minutes vers Secondes :** $\text{s} = \text{min} \times 60$
    **Minutes vers Heures :** $\text{h} = \frac{\text{min}}{60}$
    **Heures vers Minutes :** $\text{min} = \text{h} \times 60$
    **Secondes vers Heures :** $\text{h} = \frac{\text{s}}{3600}$
    **Heures vers Secondes :** $\text{s} = \text{h} \times 3600$


## 5.2. Analyse des erreurs potentielles et idées d'amélioration

Lors de la réalisation du projet, plusieurs difficultés techniques ont été identifiées et résolues :

    **Gestion des nombres à virgule et des arrondis :** Bash ne traitant que les entiers, l'usage de `bc` avec `scale=4` a permis d'éviter les troncatures lors des divisions (ex. `90 minutes = 1.5000 heures`). Le remplacement automatique de la virgule `,` par le point `.` évite également les erreurs de syntaxe dans `bc`.
    **Validation des saisies :** Des tests par expressions régulières bloquent les caractères non numériques et les durées négatives.


Pour améliorer ce programme dans une future version, nous proposons :

    **L'ajout d'une interface graphique** avec des outils Linux comme `zenity` ou `dialog` pour rendre l'utilisation plus visuelle.
    **La sauvegarde d'un historique des conversions** dans un fichier journal (`historique.log`) avec la date et l'heure de chaque calcul.


## 5.3. Conclusion générale

Ce projet nous a permis de mettre en pratique la programmation modulaire en **Bash** sous Ubuntu, la manipulation de calculs décimaux avec **`bc`**, ainsi que le travail collaboratif réel sur **GitHub** à l'aide de branches dédiées et de Pull Requests. Le convertisseur obtenu est fiable, extensible et simple d'utilisation.


## 5.4. Bibliographie / Références

    Albing, C., & Vossen, J. P. (2017). *Bash Cookbook : Solutions and Examples for Bash Users* (2nd ed.). O'Reilly Media.
    Canonical Ltd. (2024). *Ubuntu Server Guide : Command Line and Shell Scripting*. Documentation officielle Ubuntu.
    Free Software Foundation. (2022). *GNU Bash Reference Manual* (Version 5.2). GNU Operating System.
    Free Software Foundation. (2021). *GNU bc : An Arbitrary Precision Calculator Language*. GNU Operating System.
    Robbins, A., & Beebe, N. H. F. (2005). *Classic Shell Scripting : Hidden Commands that Unlock the Power of Unix*. O'Reilly Media.
    Shotts, W. (2019). *The Linux Command Line : A Complete Introduction* (2nd ed.). No Starch Press.
