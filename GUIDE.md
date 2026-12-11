# GUIDE D'INSTALLATION ET D'UTILISATION – DRY FOREST

## 1. Installation de la base de données

La base de données utilisée par le projet est PostgreSQL.

### Étape 1 : Créer la base de données

Créer une nouvelle base de données nommée :

```sql
CREATE DATABASE dryforest;
```

### Étape 2 : Créer les tables et les vues

Dans la base de données `dryforest`, exécuter les scripts suivants dans cet ordre :

1. `suivi-postgres.sql`
2. `view-postgres.sql`

Ces fichiers se trouvent dans le dossier `base/` du projet.

### Étape 3 : Insérer les données nécessaires au fonctionnement

Le fichier `data.sql` contient des données de test.

Pour initialiser la base de données, récupérer uniquement les données nécessaires au fonctionnement de l'application, notamment celles des tables suivantes :

- `role`
- `gender`
- `person`
- `species_type`
- `species`
- `site`
- `species_site`
- `task`
- `pot`
- `severity`
- `nursery_type_incident`
- `nursery_observation_type`

**Attention :** les données présentes dans `data.sql` sont des données de test. Elles ne doivent pas être considérées comme des données réelles de l'organisation. Seules les données nécessaires à l'initialisation de l'application doivent être insérées.

## 2. Installation et démarrage du backend

Le backend est développé avec Spring Boot et utilise Maven pour la gestion des dépendances.

### Étape 1 : Configurer la connexion à la base de données

Dans le fichier `application.properties` (ou `application.yml`), vérifier et adapter les paramètres de connexion à PostgreSQL :

- Adresse du serveur.
- Port PostgreSQL.
- Nom de la base de données : `dryforest`.
- Nom d'utilisateur et mot de passe PostgreSQL.

### Étape 2 : Démarrer le backend

Ouvrir un terminal dans le dossier `dryforest/`, puis exécuter :

```bash
mvn spring-boot:run
```

Le backend démarre et met à disposition les API REST utilisées par les applications web et mobile.

## 3. Installation et démarrage de l'application web

L'application web est développée avec Angular.

### Étape 1 : Installer les dépendances

Ouvrir un terminal dans le dossier `dryforest-web/`, puis exécuter :

```bash
npm install
```

### Étape 2 : Démarrer l'application

Exécuter la commande :

```bash
ng serve --open
```

L'application web s'ouvre automatiquement dans le navigateur.

## 4. Installation et démarrage de l'application mobile

L'application mobile est développée avec React Native et Expo.

### Étape 1 : Configurer l'adresse IP du serveur

Ouvrir le fichier :

```text
dry-forest/src/config/api.ts
```

Modifier l'adresse IP afin qu'elle corresponde à l'adresse IP de la machine hébergeant le backend Spring Boot.

L'application mobile doit pouvoir accéder à cette adresse pour communiquer avec le serveur.

### Étape 2 : Installer les dépendances

Ouvrir un terminal dans le dossier `dry-forest/`, puis exécuter :

```bash
npm install
```

### Étape 3 : Vérifier la compatibilité d'Expo

Vérifier que la version d'Expo Go installée sur le téléphone est compatible avec la version d'Expo utilisée par le projet (SDK 54).

### Étape 4 : Démarrer l'application mobile

Exécuter la commande :

```bash
npx expo start
```

Scanner le QR code affiché avec Expo Go pour ouvrir l'application sur le téléphone.

## 5. Connexion et utilisation des applications

### 5.1. Application web

Pour accéder à l'application web, un premier utilisateur doit être enregistré directement dans la table `user` de la base de données avec le rôle d'administrateur.

Cet utilisateur pourra ensuite :

- Se connecter à l'application web.
- Accéder au menu **Utilisateurs**.
- Créer les comptes des autres utilisateurs qui auront accès aux applications.

### 5.2. Application mobile

La première ouverture et la première connexion à l'application mobile nécessitent une connexion Internet.

Lors de la première ouverture, une configuration permet de déterminer la destination de l'application :

- Suivi des pépinières.
- Suivi de la reforestation.

Après cette configuration, la première connexion doit être effectuée en ligne afin de :

- Enregistrer localement les utilisateurs autorisés.
- Récupérer et synchroniser les données nécessaires au fonctionnement de l'application.

Une fois cette initialisation effectuée, l'application peut être utilisée hors connexion pour enregistrer des données localement.

Les données enregistrées restent disponibles après la fermeture et la réouverture de l'application. Elles pourront ensuite être synchronisées avec le serveur lorsque la connexion Internet sera disponible.

**Remarque :** l'application mobile est actuellement en phase de test. Lors de chaque recompilation de l'application, les données locales sont réinitialisées. Ce comportement devra être corrigé avant une utilisation définitive.

## 6. Limites et points à vérifier

- Les données initiales nécessaires au fonctionnement de l'application doivent être insérées directement dans la base de données.
- Le fichier `data.sql` contient uniquement des données de test. Il est nécessaire de préparer les données réelles avant la mise en production.
- La synchronisation **Push** (envoi des données enregistrées sur le mobile vers le serveur) reste à vérifier afin de garantir la bonne transmission et l'enregistrement des données dans PostgreSQL.
- La synchronisation **Pull** (récupération des données du serveur vers le mobile) a rencontré une erreur de contrainte de clé étrangère lors des tests. Ce point reste à vérifier.

## 7. Présentation des applications

### 7.1. Application web

L'application web propose les fonctionnalités suivantes :

- **Connexion :** authentification des utilisateurs.
- **Tableau de bord :** affichage d'un graphique présentant les taux de survie et de germination par espèce, avec des filtres par site et par année. Il comprend également des tableaux de statistiques par espèce, avec possibilité d'exportation aux formats CSV, Excel et PDF.
- **Gestion des sites :** consultation de la liste des sites, ajout, modification et suppression.
- **Détails des sites :** consultation des informations supplémentaires de chaque site en sélectionnant son nom dans la liste.
- **Gestion des utilisateurs :** création et suppression des comptes utilisateurs.

### 7.2. Application mobile

L'application mobile propose les fonctionnalités suivantes :

- **Configuration initiale :** choix du type d'application, entre suivi des pépinières et suivi de la reforestation.
- **Connexion :** authentification des utilisateurs.
- **Tableau de bord :** affichage d'une vue d'ensemble des activités et d'un tableau de statistiques par espèce.
- **Enregistrement et suivi des données :** saisie des pointages, des tâches effectuées, des données de germination et des autres informations relatives aux activités de pépinière.
- **Synchronisation :** échange des données entre l'application mobile et le serveur.