set -e
cd ~/Bureau/Projet_Systemes
git add -A
if git diff --cached --quiet; then
    echo "Aucun changement a envoyer."
    exit 0
fi
msg="${1:-Mise a jour du travail ($(date '+%Y-%m-%d %H:%M'))}"
git commit -m "$msg"
git push -u origin "$(git branch --show-current)"
