# Jordal – Mini Réseau Social (HTML, CSS, JavaScript, PHP & MySQL)

![Logo Jordal](assests/logo.png)

*Un petit réseau social esthétique et interactif – inspiré des grands mais en mode "fait maison"*

**Jordal** est un mini réseau social développé en HTML, CSS et JavaScript vanilla (sans framework), avec un backend **PHP** et une base de données **MySQL**. Il propose des comptes utilisateurs, des publications (texte, image, vidéo, sondage), des likes, des commentaires, le partage, les genres, le suivi et le blocage d'utilisateurs, et un historique des notifications.

Version frontend d'origine → [https://chaosftw.github.io/Msaad_Mohamed_Jordal/](https://chaosftw.github.io/Msaad_Mohamed_Jordal/)

---

## Installation (XAMPP)

1. Copier le dossier `jordal` dans `C:\xampp\htdocs\`.
2. Dans le XAMPP Control Panel, démarrer **Apache** et **MySQL**.
3. Ouvrir [http://localhost/phpmyadmin](http://localhost/phpmyadmin), onglet **Importer**, choisir `database.sql`, puis **Importer**.
   ⚠️ Ce fichier supprime l'ancienne base `jordal` et en crée une nouvelle, vide.
4. Ouvrir [http://localhost/jordal/](http://localhost/jordal/) et créer un compte.
5. Pour tester le suivi, le blocage et les notifications, créer un deuxième compte dans une fenêtre de navigation privée.

Le site doit être ouvert avec l'adresse `http://localhost/jordal/` : ouvrir `index.html` directement ou avec Live Server n'exécute pas PHP.

- Si MySQL a un mot de passe ou un autre port, modifier le début de `config.php`.
- Si une grande vidéo est refusée, mettre `upload_max_filesize=40M` et `post_max_size=42M` dans `php.ini`, puis redémarrer Apache.

---

## Technologies utilisées

- **HTML5** – Structure sémantique
- **CSS3** – Design moderne dark mode + variables CSS + animations personnalisées
- **JavaScript (ES6+)** – Manipulation du DOM, événements, `fetch` vers l'API
- **PHP 8** – Sessions, authentification, API JSON, envoi de fichiers (PDO)
- **MySQL / MariaDB** – Stockage des données
- **Font Awesome 6** – Icônes
- Aucun framework (pas de React, Vue, Laravel, etc.)

---

## Fonctionnalités principales

| Fonctionnalité      | Description                                                                 |
|---------------------|-----------------------------------------------------------------------------|
| Comptes             | Inscription, connexion, déconnexion                                          |
| Mon compte          | Modifier le nom, l'email, la bio, la photo et le mot de passe, supprimer des posts ou le compte |
| Création de posts   | Zone de texte qui grandit, emojis, image (5 Mo max), vidéo (35 Mo max)       |
| Sondages            | 2 à 4 options, pourcentages affichés après le vote                           |
| Genres              | Choix d'un genre à la publication, filtre par genre ou "All", ajout de genres |
| Likes               | Ajout/suppression, enregistrés par utilisateur                               |
| Commentaires        | Affichage/masquage + ajout en temps réel                                     |
| Partage             | Copie du texte dans le presse-papier + compteur de partages                  |
| Recherche           | Filtre instantané sur noms, contenus et commentaires (highlight)             |
| Suggestions         | Utilisateurs choisis au hasard dans la base                                  |
| Suivre / Bloquer    | Depuis le menu "trois points" d'un post                                      |
| Notifications       | Messages temporaires + page d'historique avec compteur sur la cloche         |
| Design responsive   | Adaptation mobile/tablette/desktop                                           |

*Le bouton "Public" n'est pas encore fonctionnel. Sur les écrans étroits, les boutons Image, Vidéo, Sondage et emoji sont masqués.*

---

## Structure du projet

| Fichier              | Rôle                                                        |
|----------------------|-------------------------------------------------------------|
| `index.html`         | Structure de la page principale                              |
| `style.css`          | Style du site                                                |
| `script.js`          | Interface : posts, likes, recherche, emojis, fichiers, sondages |
| `bridge.js`          | Liaison entre `script.js` et la base de données              |
| `index.php`          | Vérifie la connexion et envoie les données à la page         |
| `api.php`            | Enregistre les actions (post, like, vote, suivi, etc.)       |
| `config.php`         | Connexion à la base et fonctions communes                    |
| `register.php`, `login.php`, `logout.php` | Authentification                        |
| `account.php`        | Gestion du compte                                            |
| `notifications.php`  | Historique des notifications                                 |
| `layout.php`, `auth.css`, `feed.css` | Mise en page et styles des nouvelles parties |
| `database.sql`       | Création de la base de données                               |
| `uploads/`           | Images et vidéos envoyées par les utilisateurs               |

---

## Base de données

| Table           | Contenu                              |
|-----------------|--------------------------------------|
| `users`         | Comptes                              |
| `posts`         | Publications                         |
| `comments`      | Commentaires                         |
| `post_likes`    | Likes                                |
| `post_shares`   | Partages                             |
| `follows`       | Abonnements                          |
| `blocks`        | Utilisateurs bloqués                 |
| `poll_options`  | Options des sondages                 |
| `poll_votes`    | Votes                                |
| `notifications` | Historique des notifications         |
| `genres`        | Catégories                           |

---

## Sécurité

- Mots de passe hachés avec `password_hash()`
- Requêtes préparées (PDO) contre les injections SQL
- Texte des utilisateurs échappé contre les attaques XSS
- Jeton CSRF sur les formulaires et l'API
- Vérification du type et de la taille des fichiers envoyés

---

## Nouveautés explorées / Ce que j'ai appris

- Gestion d'un état global avec un tableau JavaScript, puis synchronisation avec une base de données
- Communication JavaScript ↔ PHP avec `fetch`, JSON et `FormData`
- Sessions PHP et authentification
- Relations entre tables MySQL (clés étrangères, suppression en cascade)
- Recherche full-text avec highlight des correspondances via `RegExp`
- Auto-ajustement de la hauteur d'un `<textarea>` selon le contenu
- Utilisation de `navigator.clipboard.writeText()`
- Animations CSS (`@keyframes`, `transform`, `backdrop-filter`)

---

## Difficultés rencontrées et solutions

| Difficulté                                    | Solution mise en place                                                   |
|-----------------------------------------------|--------------------------------------------------------------------------|
| Données perdues au rechargement de la page    | Enregistrement dans MySQL via `api.php`                                  |
| État like/partage perdu au re-render          | Propriétés `liked` et `shared` dans chaque post + tables dédiées         |
| Highlight de la recherche                     | Fonction `highlightText()` + `<span class="highlight">`                  |
| Textarea qui ne grandissait pas               | Événement `input` → `scrollHeight`, avec une hauteur maximale en CSS     |
| Barre de défilement horizontale               | Largeur fixe de 800px remplacée par `max-width`                          |
| Noms trop longs                               | `text-overflow: ellipsis`                                                |
| Code HTML écrit par un utilisateur            | Échappement avec `htmlspecialchars()`                                    |
