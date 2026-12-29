# 4. Module de conversion des unités de température

## 4.1. Formules mathématiques appliquées
Le script `scripts/conv_temperature.sh` permet de convertir les températures entre les échelles **Celsius (`°C`)**, **Fahrenheit (`°F`)** et **Kelvin (`K`)** avec l'outil **`bc`** (`scale=2`) :
- **Celsius vers Fahrenheit :** $^{\circ}\text{F} = \left(^{\circ}\text{C} \times \frac{9}{5}\right) + 32$
- **Fahrenheit vers Celsius :** $^{\circ}\text{C} = \left(^{\circ}\text{F} - 32\right) \times \frac{5}{9}$
- **Celsius vers Kelvin :** $\text{K} = ^{\circ}\text{C} + 273.15$
- **Kelvin vers Celsius :** $^{\circ}\text{C} = \text{K} - 273.15$

## 4.2. Gestion des températures négatives et validation des entrées
Contrairement à la longueur ou à la masse, une température en degrés Celsius ou Fahrenheit peut tout à fait être négative (par exemple `-40 °C = -40 °F`). Le script autorise donc les signes négatifs (`-`) pour les échelles Celsius et Fahrenheit, tout en bloquant les valeurs négatives en **Kelvin** (car `0 K` correspond au zéro absolu). De plus, les virgules sont converties automatiquement en points pour éviter toute erreur dans `bc`.
