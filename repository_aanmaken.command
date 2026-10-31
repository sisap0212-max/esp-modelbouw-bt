#!/bin/bash
# Maakt de GitHub-repository esp-modelbouw-bt aan (openbaar), zet de bestanden erin en zet
# GitHub Pages aan (main, /docs). Dubbelklik dit bestand in Finder.
cd "$(dirname "$0")" || exit 1
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
REPO=sisap0212-max/esp-modelbouw-bt
echo "== Repository $REPO aanmaken =="
if [ ! -d .git ]; then git init -q -b main; fi
git add README.md docs
git commit -q -m "Bedienpagina en versie 2.4 (Bluetooth)" || echo "(niets nieuws om vast te leggen)"
if gh repo view "$REPO" >/dev/null 2>&1; then
  echo "Repository bestaat al: bijwerken"
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$REPO.git"
  git push -u origin main
else
  gh repo create "$REPO" --public --source=. --remote=origin --push --description "Mini-billboard (Bluetooth)"
fi
gh repo edit "$REPO" --enable-wiki=false --enable-issues=false --enable-projects=false >/dev/null 2>&1
echo "== GitHub Pages aanzetten (main, /docs) =="
gh api -X POST "repos/$REPO/pages" -f "source[branch]=main" -f "source[path]=/docs" >/dev/null 2>&1 \
  || gh api -X PUT "repos/$REPO/pages" -f "source[branch]=main" -f "source[path]=/docs" >/dev/null 2>&1
gh api "repos/$REPO/pages" --jq '"Pages: " + .html_url + " (" + .status + ")"' 2>&1
echo
echo "Klaar. Over 1 a 2 minuten werkt: https://sisap0212-max.github.io/esp-modelbouw-bt/"
echo "Dit venster mag dicht."
