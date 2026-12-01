# 📱 Projet Flutter

> Application mobile développée avec **Flutter** et **Dart**.

**Auteur :** Mina El Bilaly

---

## 📌 Table des matières

1. [Présentation](#-présentation)
2. [Fonctionnalités](#-fonctionnalités)
3. [Captures d'écran](#-captures-décran)
4. [Technologies utilisées](#-technologies-utilisées)
5. [Architecture du projet](#-architecture-du-projet)
6. [Installation et lancement](#-installation-et-lancement)
7. [Compilation](#-compilation)
8. [Auteur](#-auteur)

---

## 📖 Présentation

Ce projet est une application mobile multiplateforme (Android / iOS) réalisée avec Flutter.
Elle a pour objectif de proposer une interface simple, fluide et facile à utiliser.

---

## ✨ Fonctionnalités

- ✅ Interface moderne et responsive
- ✅ Navigation entre plusieurs écrans
- ✅ Gestion des données de l'application
- ✅ Compatible Android et iOS

> 💡 Adaptez cette liste aux fonctionnalités réelles de votre application.

---

## 🖼️ Captures d'écran

Placez vos images dans le dossier `screenshots/` à la racine du projet, avec les noms ci-dessous.

| Accueil | Écran 2 | Écran 3 |
|:---:|:---:|:---:|
| <img src="screenshots/home.png" width="200"/> | <img src="screenshots/screen2.png" width="200"/> | <img src="screenshots/screen3.png" width="200"/> |
| **Page d'accueil** | **Deuxième écran** | **Troisième écran** |

---

## 🛠️ Technologies utilisées

| Technologie | Rôle |
|---|---|
| **Flutter** | Framework d'interface multiplateforme |
| **Dart** | Langage de programmation |
| **Material Design** | Composants visuels |

Les packages exacts sont listés dans le fichier [`pubspec.yaml`](pubspec.yaml).

---

## 🏗️ Architecture du projet

```
projet_flutter/
│
├── android/                 # Configuration Android
├── ios/                     # Configuration iOS
├── assets/                  # Images, icônes, polices
│   ├── images/
│   └── fonts/
├── screenshots/             # Captures d'écran pour le README
│
├── lib/
│   ├── main.dart            # Point d'entrée de l'application
│   │
│   ├── models/              # Modèles de données
│   ├── screens/             # Écrans (pages) de l'application
│   ├── widgets/             # Composants réutilisables
│   ├── services/            # Logique métier, API, base de données
│   └── utils/               # Constantes, thèmes, fonctions utiles
│
├── test/                    # Tests unitaires et de widgets
├── pubspec.yaml             # Dépendances et configuration
└── README.md                # Documentation du projet
```

### Rôle des dossiers

| Dossier | Description |
|---|---|
| `lib/main.dart` | Lance l'application et configure le thème et les routes |
| `lib/models/` | Définit la structure des données |
| `lib/screens/` | Contient chaque page visible par l'utilisateur |
| `lib/widgets/` | Regroupe les éléments d'interface réutilisables |
| `lib/services/` | Gère les accès aux données (API, stockage local) |
| `lib/utils/` | Couleurs, styles, constantes et helpers |

> 💡 Ajustez l'arborescence pour qu'elle corresponde exactement à votre projet.

---

## 🚀 Installation et lancement

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.x ou supérieure)
- [Android Studio](https://developer.android.com/studio) ou [VS Code](https://code.visualstudio.com/)
- Un émulateur ou un téléphone connecté

Vérifiez votre installation :

```bash
flutter doctor
```

### Étapes

```bash
# 1. Cloner le dépôt
git clone https://github.com/<votre-compte>/<nom-du-projet>.git

# 2. Entrer dans le dossier
cd <nom-du-projet>

# 3. Installer les dépendances
flutter pub get

# 4. Lancer l'application
flutter run
```

---

## 📦 Compilation

```bash
# Générer l'APK Android
flutter build apk --release

# Générer le bundle Android (Play Store)
flutter build appbundle --release

# Générer l'application iOS (sur macOS)
flutter build ios --release
```

---

## 👤 Auteur

**Mina El Bilaly**

Projet réalisé dans un cadre d'apprentissage et de développement mobile avec Flutter.

---

⭐ N'hésitez pas à mettre une étoile au projet s'il vous a été utile !
