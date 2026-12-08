# TP 7 — Application MVC en PHP (`BiblioMVC`)

- **Auteur :** Abderrahman Goumih
- **Module :** Programmation Web 2 (2026/2027) — FSSM Marrakech

## Architecture MVC

```text
biblio-mvc/
├── config/
│   └── Database.php            # Singleton PDO (connexion MySQL)
├── models/
│   └── Livre.php               # Modèle (SQL via PDO + requêtes préparées)
├── controllers/
│   └── LivreController.php     # Contrôleur (actions, validation, PRG, render)
├── views/
│   ├── layout/
│   │   ├── header.php          # En-tête commun
│   │   └── footer.php          # Pied de page commun
│   └── livres/
│       ├── liste.php           # Vue : catalogue des livres
│       └── formulaire.php      # Vue : formulaire d'ajout
├── sql/
│   └── biblio_mvc.sql          # Script SQL (base biblio_mvc + table livre + 3 livres)
└── index.php                   # Front controller (routage + 404/405/500)
```

## Mise en place en local (XAMPP)

1. Démarrer **Apache** et **MySQL** dans XAMPP.
2. Importer `sql/biblio_mvc.sql` dans phpMyAdmin (`http://localhost/phpmyadmin`).
3. Placer ce dossier dans `htdocs/biblio-mvc` et ouvrir `http://localhost/biblio-mvc/`.

## Scénarios vérifiés (Étape 8)

1. `index.php` → affiche le catalogue (3 livres).
2. Ajout d'un livre → insertion préparée + redirection PRG (`liste`).
3. Titre vide → erreur affichée et auteur conservé (`$old`).
4. Titre `<b>Test</b>` → échappé par `htmlspecialchars()` (protection XSS).
5. Suppression en POST + F5 → pas de double suppression (PRG).
6. `index.php?action=supprimer` en GET → `405 Méthode non autorisée`.
