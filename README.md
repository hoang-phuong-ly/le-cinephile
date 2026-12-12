# Le Cinéphile

Application web full stack de notation et de recommandation de films, réalisée en projet de groupe (1re année, CentraleSupélec - ST4 Informatique & Numérique).

Chaque utilisateur peut noter et critiquer des films, réagir aux critiques des autres, tenir son journal de spectateur, et recevoir des recommandations personnalisées, y compris pour trouver un film à regarder à deux.

## Lancer l'application en un clic

1. Installez [Node.js](https://nodejs.org) (version LTS) si ce n'est pas déjà fait. C'est le seul prérequis.
2. Téléchargez ce projet : bouton vert « Code → Download ZIP » en haut de cette page, puis dézippez-le.
3. Lancez le fichier de démarrage :
   - Windows : double-cliquez sur `lancer.bat`
   - macOS / Linux : dans un terminal ouvert dans le dossier, tapez `bash lancer.sh`

C'est tout. Le script installe automatiquement ce qui est nécessaire (uniquement au premier lancement, ce qui prend 1 à 2 minutes), démarre l'application et l'ouvre dans votre navigateur à l'adresse http://localhost:3000. Aucune autre manipulation n'est nécessaire.

Pour commencer : créez un compte (lien « Créer un compte » sur la page de connexion), notez quelques films, et vos recommandations apparaissent sur votre profil. Pour le mode duo, créez un second compte et notez aussi quelques films avec lui.

Pour arrêter l'application, fermez les fenêtres « backend » et « frontend » (Windows) ou faites Ctrl+C dans le terminal (macOS / Linux).

> Les recommandations utilisent Python 3. S'il est installé, le script s'occupe du reste ; sinon, l'application fonctionne normalement, sans les recommandations.

## Fonctionnalités

- Catalogue de films avec filtres (genre, langue) et tris
- Fiche détaillée de chaque film (synopsis, casting, bande-annonce…)
- Inscription / connexion, profil public ou privé, thème clair/sombre
- Notes par étoiles, critiques et réactions aux critiques
- **Moteur de recommandation** :
  - films similaires à un film donné
  - recommandations personnalisées à partir des notes de l'utilisateur
  - mode **duo** : films qui plaisent à deux utilisateurs à la fois

## Stack technique

| Partie | Technologies |
|---|---|
| Frontend | React 18, React Router, Vite, Axios |
| Backend | Node.js, Express, TypeORM |
| Base de données | SQLite (fournie, pré-remplie avec 158 films) |
| Recommandation | Python : vectorisation TF-IDF + réduction SVD (scikit-learn) des métadonnées des films, similarité cosinus (NumPy) |
| Données | API TMDB (The Movie Database) |

## Lancement manuel (facultatif)

Cette section n'est utile que si vous préférez lancer les serveurs vous-même au lieu d'utiliser `lancer.bat` / `lancer.sh`.

**Prérequis** : [Node.js](https://nodejs.org) 18 ou plus récent, [Git](https://git-scm.com) (ou le bouton « Code → Download ZIP » de GitHub), et Python 3 (pour les recommandations).

```bash
git clone <URL de ce dépôt>
cd le-cinephile
```

### 1. Backend (API sur http://localhost:8000)

```bash
cd backend
npm install
cp .env.example .env        # sous Windows : copy .env.example .env
npm run dev
```

La base `database.sqlite3` est déjà fournie avec les films et leurs vecteurs de recommandation : aucune migration ni clé d'API n'est nécessaire pour tester.

Pour les recommandations :

```bash
pip install -r requirements.txt
```

> Le backend utilise `python` sous Windows et `python3` sous macOS/Linux. Pour changer, définissez `PYTHON_CMD` dans `backend/.env`.

### 2. Frontend (sur http://localhost:3000)

Dans un second terminal :

```bash
cd frontend
npm install
npm run dev
```

Ouvrez ensuite http://localhost:3000. Les deux terminaux (backend et frontend) doivent rester ouverts pendant l'utilisation.

## Structure

```
backend/
  server.js              point d'entrée de l'API Express
  entities/              modèles TypeORM (User, Movie, Rating, Review, ReviewReaction)
  routes/                routes REST (users, movies, reviews, recommandations)
  services/              appel du moteur Python, gestion des erreurs
  recommendation.py      moteur de recommandation (cosinus)
  add_vect_in_moviesdb.py  calcul des vecteurs de contenu des films (TF-IDF + SVD)
  extract_movies.js      import des films depuis l'API TMDB
  database.sqlite3       base SQLite pré-remplie
frontend/
  src/pages/             pages (Accueil, Fiche film, Profil, Connexion…)
  src/components/        composants réutilisables
  src/context/           contexte d'authentification
```

## Réimporter les films depuis TMDB (facultatif)

Créez un jeton « API Read Access Token » sur https://www.themoviedb.org/settings/api, ajoutez-le dans `backend/.env` (`TMDB_TOKEN=...`), puis :

```bash
cd backend
npm run extractMovies
python add_vect_in_moviesdb.py   # nécessite pandas et scikit-learn
```

---

*Projet pédagogique : les mots de passe sont stockés sans chiffrement, l'application n'est pas destinée à la production.*
