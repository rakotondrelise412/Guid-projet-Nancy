# DRY FOREST – Suivi des pépinières

## 1. Présentation du projet

**Dry Forest** est une application conçue pour digitaliser le suivi des pépinières. Elle permet de faciliter l'enregistrement, la centralisation et le suivi des données relatives aux activités des pépinières.

Le système est composé de deux applications complémentaires :
- Une application web destinée au suivi et à la consultation des données.
- Une application mobile destinée à la collecte et à l'enregistrement des données directement sur le terrain.

## 2. Technologies utilisées

Le projet repose sur les technologies suivantes :

- **Spring Boot** : développement du backend et des API REST communes aux deux applications.
- **Angular** : développement de l'application web.
- **React Native (Expo SDK 54)** : développement de l'application mobile.
- **PostgreSQL** : gestion de la base de données.
- **SQLite** : stockage local des données sur l'application mobile.

## 3. Architecture du projet

Le système est organisé en trois parties principales :

- Backend (Spring Boot) : Gère les traitements, les données et les API utilisées par les applications web et mobile. 
- Application web (Angular) : Permet de consulter, suivre et gérer les données enregistrées dans les différentes pépinières. 
- Application mobile (React Native) : Permet aux utilisateurs d'enregistrer les données des pépinières directement sur le terrain. 

## 4. Prérequis

Avant de lancer le projet, les outils suivants doivent être installés :

- **Java JDK** : pour exécuter le backend Spring Boot.
- **Maven** : pour gérer les dépendances et compiler le backend.
- **Node.js et npm** : pour installer les dépendances et lancer les applications web et mobile.
- **Angular CLI** : pour lancer et construire l'application web.
- **PostgreSQL** : pour héberger la base de données.

Les étapes d'installation et de configuration sont détaillées dans le fichier `GUIDE.md`.

## 5. Structure du projet

Le projet est organisé de la manière suivante :

```text
Projet Dry Forest/
│
├── base/              # Scripts de base de données
├── dryforest/         # Backend Spring Boot
├── dryforest-web/     # Application web Angular
├── dry-forest/        # Application mobile React Native
│
├── README.md          # Présentation générale du projet
└── GUIDE.md           # Guide d'installation et d'utilisation
```

## 6. Documentation

Pour obtenir les instructions d'installation, de configuration, de démarrage et d'utilisation des différentes applications, veuillez consulter le fichier **GUIDE.md**.