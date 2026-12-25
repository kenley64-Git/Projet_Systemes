cat > PLAN_DE_TRAVAIL.md <<'EOF'
# Plan de travail — Projet 14 : Script Bash pour la Conversion d'Unités Mathématiques

## Répartition des tâches entre les 5 membres

### 1. Mylove ANDRE (`feat-mylove`) — Menu principal & Assemblage
- **Fichiers :** `scripts/convertisseur.sh`, `configs/unites.conf`, `rapport/01-intro-menu.md`
- **Tâches :** Création du menu interactif, gestion de la boucle `while` pour enchaîner plusieurs conversions et assemblage des 4 modules.

### 2. Kenley CHERY (`feat-kenley`) — Module Longueur
- **Fichiers :** `scripts/conv_longueur.sh`, `rapport/02-longueur.md`
- **Tâches :** Conversions de longueur (mètres <-> kilomètres, centimètres <-> mètres) avec `bc`, gestion des arrondis et des erreurs de saisie.

### 3. Benz-Carl DUPEROY (`feat-benz`) — Module Masse
- **Fichiers :** `scripts/conv_masse.sh`, `rapport/03-masse.md`
- **Tâches :** Conversions de masse (grammes <-> kilogrammes, kilogrammes <-> livres) avec `bc` et validation des entrées utilisateur.

### 4. Warkens Holmando BELDOR (`feat-warkens`) — Module Température
- **Fichiers :** `scripts/conv_temperature.sh`, `rapport/04-temperature.md`
- **Tâches :** Conversions de température (Celsius <-> Fahrenheit, Celsius <-> Kelvin) avec `bc`, incluant les températures négatives.

### 5. Wencky MONDESIR (`feat-wencky`) — Module Temps & Conclusion
- **Fichiers :** `scripts/conv_temps.sh`, `rapport/05-temps-conclusion.md`
- **Tâches :** Conversions de temps (secondes <-> minutes <-> heures) avec `bc`, analyse des erreurs potentielles, idées d'amélioration et bibliographie.
