#!/usr/bin/env bash
# Le Cinéphile : lancement automatique (macOS / Linux)
cd "$(dirname "$0")" || exit 1

echo "   Le Cinéphile - lancement automatique"

if ! command -v node >/dev/null 2>&1; then
  echo "[ERREUR] Node.js n'est pas installé. Installez-le depuis https://nodejs.org puis relancez."
  read -r -p "Appuyez sur Entrée pour fermer..." _
  exit 1
fi

[ -f backend/.env ] || cp backend/.env.example backend/.env

if [ ! -d backend/node_modules ]; then
  echo "[1/3] Installation du backend (première fois seulement)..."
  (cd backend && npm install)
fi
if [ ! -d frontend/node_modules ]; then
  echo "[2/3] Installation du frontend (première fois seulement)..."
  (cd frontend && npm install)
fi

PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then
  echo "[INFO] Python introuvable : l'application marche, mais sans recommandations."
elif ! "$PY" -c "import numpy" >/dev/null 2>&1; then
  echo "[3/3] Installation de NumPy pour les recommandations..."
  "$PY" -m pip install --quiet --user numpy 2>/dev/null || "$PY" -m pip install --quiet --break-system-packages numpy
fi

echo "Démarrage des serveurs..."
(cd backend && npm start) &
BACK=$!
(cd frontend && npm run dev) &
FRONT=$!
trap 'echo; echo "Arrêt..."; kill $BACK $FRONT 2>/dev/null; exit 0' INT TERM

sleep 6
URL="http://localhost:3000"
if command -v open >/dev/null 2>&1; then open "$URL"; elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL"; fi
echo
echo "Application ouverte : $URL  (Ctrl+C dans ce terminal pour arrêter)"
wait
