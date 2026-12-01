# TP Flutter – Widgets
## Icon, CircleAvatar, Card et ListTile

**Module :** Développement Mobile  
**Filière :** 2ACINFO  
**Établissement :** Université Mundiapolis  
**Enseignant :** Pr. Ayad  
**Travail réalisé par :** NOM1 et NOM2  
**Année universitaire :** 2026–2027

---

## 1. Présentation du TP

Ce TP a pour objectif de découvrir et d'utiliser quatre widgets importants de Flutter : `Icon`, `CircleAvatar`, `Card` et `ListTile`.

Nous avons réalisé une application composée de plusieurs écrans. Chaque écran présente un widget, ses principales utilisations et des exemples pratiques. Le dernier écran rassemble les quatre widgets dans un mini-projet : un annuaire des étudiants.

## 2. Objectifs

À la fin de ce TP, nous devons être capables de :

- afficher et personnaliser des icônes avec `Icon` ;
- afficher une photo, des initiales ou une icône avec `CircleAvatar` ;
- organiser des informations dans des cartes avec `Card` ;
- créer des lignes de liste avec `ListTile` ;
- combiner ces widgets dans une application Flutter ;
- ajouter des interactions simples : clics, favoris, recherche et navigation.

## 3. Technologies et outils utilisés

| Outil / technologie | Utilisation |
|---|---|
| Flutter | Développement de l'application mobile |
| Dart | Langage de programmation |
| Material 3 | Style de l'interface |
| Visual Studio Code | Écriture et organisation du code |
| Émulateur Android / téléphone | Exécution et test de l'application |

## 4. Architecture du projet

Le projet est organisé en plusieurs dossiers pour séparer le démarrage de l'application, les modèles et les différents écrans.

```text
TP_Widgets_NOM1_NOM2/
│
├── assets/
│   └── images/
│       └── profil.png
│
├── screenshots/
│   ├── 01_menu.png
│   ├── 02_icon_page.png
│   ├── 03_avatar_page.png
│   ├── 04_card_page.png
│   ├── 05_listtile_page.png
│   ├── 06_contacts_page.png
│   └── 07_detail_page.png
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   └── etudiant.dart
│   │
│   └── pages/
│       ├── icon_page.dart
│       ├── avatar_page.dart
│       ├── card_page.dart
│       ├── listtile_page.dart
│       └── contacts_page.dart
│
├── pubspec.yaml
└── README.md
```

**Rôle des principaux fichiers :**

- `main.dart` : démarre l'application et affiche le menu principal.
- `models/etudiant.dart` : contient la classe `Etudiant` et les informations d'un étudiant.
- `icon_page.dart` : présente les exemples du widget `Icon`.
- `avatar_page.dart` : présente les différentes utilisations de `CircleAvatar`.
- `card_page.dart` : présente les cartes `Card`, `Card.filled` et `Card.outlined`.
- `listtile_page.dart` : présente les lignes de liste et les paramètres.
- `contacts_page.dart` : affiche l'annuaire et permet d'ouvrir la fiche d'un étudiant.
- `assets/images/` : contient les images locales utilisées dans l'application.
- `screenshots/` : contient les captures d'écran réelles de l'application.

> Si les noms ou l'organisation de vos fichiers sont différents, adaptez cette architecture pour qu'elle corresponde exactement à votre projet.

## 5. Présentation des parties réalisées

### Partie 1 – Widget Icon

Le widget `Icon` permet d'afficher un pictogramme dans l'application. Flutter propose plusieurs icônes Material avec la classe `Icons` et des icônes de style iOS avec `CupertinoIcons`.

Dans cette partie, l'écran présente :

- trois icônes avec différentes tailles : 24, 40 et 64 ;
- une grille de huit services universitaires, par exemple l'emploi du temps, les notes, la bibliothèque et la messagerie ;
- un texte sous chaque icône ;
- un `semanticLabel` pour améliorer l'accessibilité ;
- au moins une icône `CupertinoIcons` ;
- un `IconButton` qui affiche un `SnackBar` lorsque l'utilisateur clique dessus.

**Capture d'écran – Partie Icon**

![Écran Icon](screenshots/02_icon_page.png)

*Ajouter ici la capture réelle de l'écran Icon, prise depuis l'application en cours d'exécution.*

**Question de réflexion : quelle est la différence entre Icon et IconButton ?**

`Icon` sert uniquement à afficher une icône. Il ne réalise pas d'action lorsqu'on appuie dessus. `IconButton` est un bouton contenant une icône. Il permet donc de déclencher une action, par exemple afficher un message ou ouvrir un autre écran.

### Partie 2 – Widget CircleAvatar

`CircleAvatar` permet d'afficher un élément circulaire, généralement une photo de profil, des initiales ou une icône.

Dans cette partie, l'écran présente :

- un avatar avec des initiales ;
- un avatar avec une image provenant d'Internet ;
- un avatar avec une icône ;
- un avatar utilisant une image locale placée dans `assets/images/` ;
- une fonction `initiales()` pour récupérer les initiales d'un nom complet ;
- cinq avatars avec des couleurs différentes ;
- un avatar avec une bordure ;
- un badge vert indiquant le statut « en ligne » avec `Stack` et `Positioned` (bonus).

**Capture d'écran – Partie CircleAvatar**

![Écran CircleAvatar](screenshots/03_avatar_page.png)

*Ajouter ici la capture réelle de l'écran CircleAvatar.*

**Question de réflexion : que se passe-t-il si l'URL de l'image est invalide et qu'aucun child n'est fourni ?**

L'image ne peut pas être chargée. L'avatar risque alors de ne pas afficher le contenu attendu. Pour éviter cela, on peut prévoir un affichage de secours : des initiales ou une icône avec une couleur de fond. On peut également gérer l'erreur de chargement de l'image.

### Partie 3 – Widget Card

Le widget `Card` permet de regrouper des informations dans un conteneur visuel. Il est utile pour présenter un cours, un produit ou un profil.

Dans cette partie, l'écran présente :

- une carte `Card` avec une élévation de 4 ;
- une carte `Card.filled` ;
- une carte `Card.outlined` ;
- une carte de cours contenant une image, un titre et une description ;
- deux boutons : `TextButton` (« Détails ») et `FilledButton` (« S'inscrire ») ;
- quatre cartes de cours générées avec `ListView.builder` ;
- des cartes cliquables avec `InkWell` ;
- un `SnackBar` qui affiche le nom du cours sélectionné.

**Capture d'écran – Partie Card**

![Écran Card](screenshots/04_card_page.png)

*Ajouter ici la capture réelle de l'écran Card.*

**Question de réflexion : pourquoi place-t-on InkWell à l'intérieur de Card ?**

On place généralement `InkWell` à l'intérieur de `Card` pour rendre le contenu de la carte cliquable tout en conservant l'apparence de la carte. Cela permet aussi d'obtenir l'effet visuel du toucher, appelé effet d'ondulation (*ripple*).

### Partie 4 – Widget ListTile

`ListTile` permet de construire une ligne de liste avec un élément à gauche, un titre, éventuellement un sous-titre et un élément à droite.

Dans cette partie, l'écran Paramètres présente :

- plusieurs lignes : compte, notifications, langue, confidentialité, aide et déconnexion ;
- une icône `leading` et un élément `trailing` ;
- des séparateurs avec `Divider` ou `ListTile.divideTiles` ;
- un `SwitchListTile` fonctionnel ;
- un `CheckboxListTile` fonctionnel ;
- une ligne utilisant `isThreeLine: true` ;
- la sélection d'une seule ligne à la fois ;
- une option Déconnexion en rouge avec une boîte de confirmation `AlertDialog`.

**Capture d'écran – Partie ListTile**

![Écran ListTile](screenshots/05_listtile_page.png)

*Ajouter ici la capture réelle de l'écran Paramètres.*

**Question de réflexion : quels sont les avantages de ListTile par rapport à Row ?**

`ListTile` fournit une structure déjà organisée pour les lignes de liste. Il gère facilement le titre, le sous-titre, les icônes et les actions. Il respecte les conventions Material Design et demande moins de code qu'un `Row` construit manuellement.

### Partie 5 – Mini-projet : Annuaire 2ACINFO

Cette partie rassemble les quatre widgets étudiés dans un petit annuaire d'étudiants.

Le mini-projet comprend :

- une classe `Etudiant` avec le prénom, le nom, l'email, le téléphone, une photo facultative et le statut favori ;
- une liste d'au moins huit étudiants fictifs ;
- une `Card` contenant un `ListTile` pour chaque étudiant ;
- un `CircleAvatar` avec une photo ou les initiales ;
- une étoile permettant d'ajouter ou de retirer un favori ;
- le nombre de favoris affiché dans l'`AppBar` ;
- une page de détail ouverte avec `Navigator.push` ;
- les informations de contact et la filière sur la page de détail.

**Capture d'écran – Liste des contacts**

![Annuaire des étudiants](screenshots/06_contacts_page.png)

*Ajouter ici la capture réelle de la liste des étudiants.*

**Capture d'écran – Détail d'un étudiant**

![Détail étudiant](screenshots/07_detail_page.png)

*Ajouter ici la capture réelle de la page de détail d'un étudiant.*

### Fonctionnalités bonus

Les fonctionnalités bonus prévues dans le TP sont :

- recherche d'un étudiant par son nom ;
- suppression d'un étudiant par glissement avec `Dismissible` ;
- regroupement des étudiants par première lettre du nom ;
- prise en charge du thème sombre.

**Capture d'écran – Recherche ou bonus**

![Fonctionnalité bonus](screenshots/08_bonus.png)

*Ajouter cette capture uniquement si la fonctionnalité bonus est réellement présente dans votre application.*

## 6. Menu principal de l'application

Le menu principal permet d'accéder aux différents écrans du TP. Chaque partie est séparée afin de faciliter la navigation et les tests.

**Capture d'écran – Menu principal**

![Menu principal](screenshots/01_menu.png)

*Ajouter ici la capture réelle du menu principal.*

## 7. Tests de l'application

Après le développement, nous devons vérifier les points suivants :

| Test | Résultat à vérifier |
|---|---|
| Ouverture de l'application | Le menu principal s'affiche |
| Navigation | Les cinq écrans sont accessibles |
| Icône cliquable | Le SnackBar apparaît |
| Avatars | Les initiales, icônes et images s'affichent |
| Cartes de cours | Les cartes sont visibles et cliquables |
| Paramètres | Le Switch et la Checkbox changent d'état |
| Sélection | Une seule ligne est sélectionnée à la fois |
| Déconnexion | La boîte de confirmation apparaît |
| Favoris | L'étoile et le nombre de favoris sont mis à jour |
| Détail étudiant | La page de détail s'ouvre correctement |

**Important :** indiquez dans ce tableau uniquement les tests que vous avez réellement effectués.

## 8. Difficultés rencontrées et solutions

Pendant la réalisation, certaines difficultés peuvent apparaître :

- **Affichage des images :** vérifier le chemin des images locales et leur déclaration dans `pubspec.yaml`.
- **Navigation entre les écrans :** utiliser `Navigator.push` pour ouvrir une nouvelle page.
- **Mise à jour des favoris et des paramètres :** utiliser un `StatefulWidget` et `setState()`.
- **Organisation des éléments :** utiliser `Column`, `Row`, `Wrap`, `GridView` et `ListView` selon le besoin.

Cette section peut être complétée avec les difficultés réellement rencontrées pendant le TP.

## 9. Lancement du projet

### Prérequis

- Flutter installé ;
- Dart disponible avec Flutter ;
- Visual Studio Code ou Android Studio ;
- un émulateur Android, un téléphone ou Chrome compatible.

### Commandes à exécuter

Ouvrir un terminal dans le dossier du projet, puis exécuter :

```bash
flutter doctor
flutter pub get
flutter run
```

Pour lancer l'application sur Chrome, si la cible Web est configurée :

```bash
flutter run -d chrome
```

## 10. Conclusion

Ce TP nous a permis de découvrir quatre widgets essentiels de Flutter : `Icon`, `CircleAvatar`, `Card` et `ListTile`.

Nous avons appris à afficher des icônes, créer des avatars, organiser des informations dans des cartes et construire des listes interactives. Le mini-projet Annuaire 2ACINFO nous a permis de combiner ces widgets dans une application simple.

Ce travail nous a également aidés à mieux comprendre la navigation entre les écrans, la gestion de l'état avec `setState()` et l'organisation d'un projet Flutter.

## 11. Références

- Documentation officielle Flutter : https://docs.flutter.dev/
- Documentation API Flutter : https://api.flutter.dev/
- Widget Icon : https://api.flutter.dev/flutter/widgets/Icon-class.html
- Widget CircleAvatar : https://api.flutter.dev/flutter/material/CircleAvatar-class.html
- Widget Card : https://api.flutter.dev/flutter/material/Card-class.html
- Widget ListTile : https://api.flutter.dev/flutter/material/ListTile-class.html

---

**Fin du compte rendu**
