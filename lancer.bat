@echo off
title Le Cinephile
cd /d "%~dp0"

echo ==========================================
echo    Le Cinephile - lancement automatique
echo ==========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [ERREUR] Node.js n'est pas installe.
  echo Installez-le depuis https://nodejs.org puis relancez ce fichier.
  start https://nodejs.org
  pause
  exit /b 1
)

if not exist "backend\.env" copy "backend\.env.example" "backend\.env" >nul

if not exist "backend\node_modules" (
  echo [1/3] Installation du backend, premiere fois seulement...
  pushd backend
  call npm install
  popd
)

if not exist "frontend\node_modules" (
  echo [2/3] Installation du frontend, premiere fois seulement...
  pushd frontend
  call npm install
  popd
)

where python >nul 2>nul
if errorlevel 1 (
  echo [INFO] Python introuvable : l'application marche, mais sans recommandations.
) else (
  python -c "import numpy" >nul 2>nul
  if errorlevel 1 (
    echo [3/3] Installation de NumPy pour les recommandations...
    python -m pip install --quiet numpy
  )
)

echo.
echo Demarrage des serveurs (deux fenetres vont s'ouvrir, ne les fermez pas)...
start "Le Cinephile - backend" /d "%~dp0backend" cmd /k npm start
start "Le Cinephile - frontend" /d "%~dp0frontend" cmd /k npm run dev

timeout /t 6 /nobreak >nul
start http://localhost:3000

echo.
echo L'application est ouverte dans votre navigateur : http://localhost:3000
echo Pour l'arreter, fermez les deux fenetres "backend" et "frontend".
echo.
pause
