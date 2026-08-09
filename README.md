# README.md

# 📘 Documentation pour l'utilisation de l'application

Cette documentation décrit les différentes étapes d'utilisation de notre application et les fonctionnalités disponibles pour les utilisateurs.

---

## 🔑 Connexion

1. **Accès** : L'utilisateur doit se connecter en utilisant son **nom d'utilisateur** et son **mot de passe**.
2. Une fois connecté, l'utilisateur est redirigé vers la **homepage** de l'application.

---

## 📂 Fonctionnalités principales

### 1️⃣ Upload d'un fichier

- **Étape 1** : L'utilisateur sélectionne l'option **"Ajouter un fichier"** sur la homepage.
- **Étape 2** :
  - L'utilisateur télécharge le fichier à envoyer.
  - Il renseigne également le **destinataire** (le signataire du document).

### 2️⃣ Signature d'un document

- **Étape 1** : L'utilisateur sélectionne l'option **"Signer un document"**.
- **Étape 2** : Accès à la liste des documents disponibles, classés en trois catégories :
  - 📄 **Tous les documents**
  - ✍️ **Documents en cours de signature**
  - ✅ **Documents signés**
- **Étape 3** :
  - L'utilisateur sélectionne le document qu'il souhaite signer.
  - Une fois sélectionné, les détails suivants s'affichent :
    - 📌 **Nom du document**
    - 👤 **Signataires**
    - ✍️ **Modes de signature** disponibles :
      - Saisie d'un texte
      - Téléchargement d'un fichier de signature
      - Utilisation d'un **pad de signature**
- **Étape 4** : Après avoir signé le document, l'utilisateur peut l'envoyer.

---

## 🔒 Authentification et sécurisation

- Après l'envoi du document signé, l'utilisateur doit s'authentifier via un dispositif appelé **GripID**.
  - Le GripID utilise la **reconnaissance faciale** pour vérifier l'identité de l'utilisateur.
- Une fois l'authentification réussie, l'utilisateur peut :
  - 📥 **Télécharger le document signé**, sécurisé par la biométrie.

---

## 🔄 Retour à la homepage

Après avoir complété les tâches, l'utilisateur revient à la homepage où il peut :
- ✍️ **Continuer à signer d'autres documents**
- 📤 **Uploader de nouveaux fichiers**
- 🔓 **Se déconnecter** de l'application.

---

# Documentation Technique - Front-End

## 📌 Introduction
On détaille la structure et le fonctionnement du front-end de l'application de signature numérique sécurisée. L'interface utilisateur est développée en Vue.js et permet aux utilisateurs de gérer leurs documents, contacts et notifications, tout en intégrant une authentification biométrique via un dispositif externe.

---

## 📂 Architecture Générale
L'application front-end est composée de plusieurs **vues principales** et **composants réutilisables**.

### 📌 Vues principales
- **`Depot.vue`** : Interface de dépôt de documents.
- **`Help.vue`** : Page d'aide et support utilisateur.
- **`HomePage.vue`** : Page principale après connexion.
- **`Login.vue`** : Interface de connexion.
- **`MesContacts.vue`** : Gestion des contacts.
- **`MesDocuments.vue`** : Gestion des documents.
- **`Signer.vue`** : Interface de signature numérique.
- **`Profile.vue`** : Gestion du profil utilisateur.

### 🔧 Composants réutilisables
- **`ListeDeDocuments.vue`** : Liste des documents disponibles.
- **`LoadingScreen.vue`** : Écran de chargement.
- **`NotificationBox.vue`** : Affichage des notifications.
- **`PadSignature.vue`** : Interface de capture de signature numérique.
- **`PDFViewer.vue`** : Visionneuse de documents PDF.
- **`PreviewDocument.vue`** : Aperçu d'un document avant signature.

---

## 📜 Description des Fichiers

### 📌 Vues Principales

#### `Depot.vue`
- 🎯 **Objectif** : Dépôt de nouveaux documents.
- 🛠️ **Fonctionnalités** : Sélection de fichiers à signer et envoie du fichier au destinataire via un mail.

#### `Help.vue`
- 🎯 **Objectif** : Assistance utilisateur et documentation.
- 🛠️ **Fonctionnalités** : FAQ et support interactif.

#### `HomePage.vue`
- 🎯 **Objectif** : Accueil principal après connexion.
- 🛠️ **Fonctionnalités** : Accès rapide aux fonctionnalités clés.

#### `Login.vue`
- 🎯 **Objectif** : Authentification des utilisateurs.
- 🛠️ **Fonctionnalités** : Connexion à la l'application via un token.

#### `MesContacts.vue`
- 🎯 **Objectif** : Gestion des contacts.
- 🛠️ **Fonctionnalités future** : Ajout, suppression et modification des contacts.

#### `MesDocuments.vue`
- 🎯 **Objectif** : Gestion et consultation des documents.
- 🛠️ **Fonctionnalités** : Liste et actions sur les fichiers.

#### `Signer.vue`
- 🎯 **Objectif** : Interface principale de signature numérique.
- 🛠️ **Fonctionnalités** : Vérification d'identité grâce au device et signature de documents apres authentification.

#### `Profile.vue`
- 🎯 **Objectif** : Gestion des informations du profil.
- 🛠️ **Fonctionnalités** : Modification et mise à jour des informations utilisateur.

### 🔧 Composants Réutilisables

#### `ListeDeDocuments.vue`
- 🎯 **Objectif** : Affichage des documents disponibles.

#### `LoadingScreen.vue`
- 🎯 **Objectif** : Affichage de l'écran de chargement.

#### `NotificationBox.vue`
- 🎯 **Objectif** : Gestion des notifications utilisateur.

#### `PadSignature.vue`
- 🎯 **Objectif** : Capture de signature biométrique.

#### `PDFViewer.vue`
- 🎯 **Objectif** : Affichage et navigation des fichiers PDF.

#### `PreviewDocument.vue`
- 🎯 **Objectif** : Aperçu du document avant la signature.

---

## 🔗 Intégration avec le Backend
L'application interagit avec une API backend pour :
- 🔐 **Authentification** des utilisateurs.
- 📄 **Récupération et stockage** des documents.
- 📇 **Gestion des contacts et notifications**.
- ✍️ **Validation et application des signatures numériques**.

Les requêtes sont effectuées via des appels API REST (`GET`, `POST`, `PUT`).

---

## 🔒 Sécurité et Authentification
L'application repose sur un dispositif biométrique externe pour l'authentification.

### 🔑 Principaux aspects sécuritaires :
- Vérification d'identité avant toute signature.
- Stockage sécurisé des documents et signatures.
- Chiffrement des communications entre le front-end et le backend.

---

## 🚀 Conclusion
Ce front-end Vue.js offre une interface intuitive et sécurisée pour la gestion et la signature numérique de documents. Il s'intègre avec un dispositif biométrique et communique avec un backend sécurisé.

---

# Documentation Technique - Backend

## 📌 Introduction
Description la structure et le fonctionnement du backend de l'application de signature numérique sécurisée. Le backend est développé en Python avec **FastAPI** et gère l'authentification, la gestion des utilisateurs et des documents, ainsi que l'intégration avec un dispositif biométrique.

---

## 📂 Architecture Générale

Le backend est organisé en plusieurs modules :

### 📌 Modules principaux
- **`auth.py`** : Gestion de l'authentification et de la connexion des utilisateurs.
- **`token.py`** : Génération et validation des jetons d'authentification JWT.
- **`user.py`** : Gestion des utilisateurs (création, stockage, récupération).
- **`document.py`** : Gestion des documents (téléversement, signature, récupération).
- **`generateSignature.py`** : Génération d'images de signature numérique.
- **`modifypdf.py`** : Ajout de la signature à un document PDF.

---

## 📜 Description des Fichiers

### 📌 `auth.py` - Authentification
- 🎯 **Objectif** : Gérer l'inscription, la connexion et l'authentification biométrique.
- 🛠️ **Fonctionnalités** :
  - Inscription et enregistrement de nouveaux utilisateurs.
  - Authentification avec mot de passe et validation JWT.
  - Authentification biométrique via certificat numérique.
  - Routes API sécurisées via OAuth2.

### 📌 `token.py` - Gestion des Tokens JWT
- 🎯 **Objectif** : Gérer les jetons JWT pour l'authentification.
- 🛠️ **Fonctionnalités** :
  - Génération et validation de jetons JWT.
  - Hachage et vérification des mots de passe.
  - Gestion de l'expiration des tokens.

### 📌 `user.py` - Gestion des Utilisateurs
- 🎯 **Objectif** : Stocker et gérer les informations des utilisateurs.
- 🛠️ **Fonctionnalités** :
  - Création d'un utilisateur avec identifiants et rôle.
  - Stockage des informations personnelles (email, téléphone).
  - Attribution de documents à un utilisateur.

### 📌 `document.py` - Gestion des Documents
- 🎯 **Objectif** : Gérer l'upload, l'affectation et la signature des documents.
- 🛠️ **Fonctionnalités** :
  - Téléversement de fichiers (PDF, DOCX).
  - Affectation des documents aux utilisateurs.
  - Récupération des documents assignés.
  - Vérification de l'état de signature des documents.

### 📌 `generateSignature.py` - Génération d'Image de Signature
- 🎯 **Objectif** : Générer une image représentant une signature numérique.
- 🛠️ **Fonctionnalités** :
  - Création d'une image avec texte personnalisé.
  - Gestion de la police et du formatage.
  - Sauvegarde de l'image au format PNG.

### 📌 `modifypdf.py` - Modification de PDF
- 🎯 **Objectif** : Ajouter une signature numérique à un document PDF.
- 🛠️ **Fonctionnalités** :
  - Superposition d'une image de signature sur un fichier PDF.
  - Gestion de la position de la signature.
  - Sauvegarde du document signé.

---

## 🔗 Intégration avec le Frontend
Le backend communique avec le frontend via une API REST qui permet :
- 📄 **L'authentification et la gestion des utilisateurs**.
- 📂 **Le téléversement et la récupération des documents**.
- ✍️ **L'intégration du dispositif biométrique pour la signature**.

Les requêtes sont effectuées via des endpoints FastAPI et les données sont échangées au format JSON.

---

## 🔒 Sécurité et Authentification
Le backend implémente plusieurs mesures de sécurité :
- **Authentification par JWT** pour les requêtes sécurisées.
- **Vérification des identifiants** avec hachage des mots de passe.
- **Validation certificat TLS**délivré uniquement après authentification par biométrie pour garantir la non répudiation des signatures.
- **Stockage sécurisé** des documents et certificats.

---

## 🚀 Conclusion
Ce backend FastAPI assure une gestion sécurisée des utilisateurs et des documents avec intégration d'une signature numérique biométrique. Il permet une communication fluide avec le frontend et garantit un haut niveau de sécurité pour l'authentification et la signature.

---

# Documentation Technique - Backend Sécurisé

## 📌 Introduction
Ce document détaille la gestion des certificats et la sécurité cryptographique du backend. Cette partie assure la validation et la gestion des signatures numériques à l'aide de certificats stockés et envoyés par le device.

---

## 📂 Architecture de Sécurité
Le backend intègre plusieurs modules liés à la vérification et la gestion des certificats :

### 📌 Modules Sécurisés
- **`verifSign.py`** : Vérification de l'intégrité des signatures numériques.
- **`verifychaincert.py`** : Validation de la chaîne de certificats.
- **`document.py`** : Gestion des documents incluant la vérification des signatures et la certification.
- **`chain.pem`** : Chaîne de certificats utilisée pour la vérification des signatures.
- **`sigcert.pem`** : Certificat utilisé pour la signature numérique.

---

## 📜 Description des Fichiers

### 📌 `verifSign.py` - Vérification des Signatures
- 🎯 **Objectif** : Vérifier qu'un document signé correspond à son empreinte hashée et a été signé avec une clé valide.
- 🛠️ **Fonctionnalités** :
  - Chargement d'une clé publique depuis un certificat.
  - Vérification de l'empreinte hashée du document.
  - Déchiffrement de la signature et comparaison avec l'empreinte originale.

### 📌 `verifychaincert.py` - Validation de la Chaîne de Certificats
- 🎯 **Objectif** : Vérifier l'authenticité des certificats utilisés pour signer les documents.
- 🛠️ **Fonctionnalités** :
  - Chargement et parsing de la chaîne de certificats.
  - Vérification de la signature de chaque certificat avec son émetteur.
  - Vérification du certificat racine pour garantir l'intégrité.

### 📌 `document.py` - Gestion et Vérification des Documents
- 🎯 **Objectif** : Gérer l'upload, le stockage et la validation cryptographique des documents.
- 🛠️ **Fonctionnalités** :
  - Calcul de l'empreinte hash d'un document PDF.
  - Stockage et récupération des certificats pour validation.
  - Vérification de la signature d'un document en comparant les certificats et les données signées.

### 📌 `chain.pem` - Chaîne de Certificats
- 🎯 **Objectif** : Stocker la chaine de certificat envoyée par le GripID pour la vérifier
- 📂 **Contenu** : Une série de certificats codés en PEM, contenant l'autorité de certification et les certificats intermédiaires.

### 📌 `sigcert.pem` - Certificat de Signature
- 🎯 **Objectif** : Stocker le certificat de signature envoyé par le GripID pour vérifier la signature
- 📂 **Contenu** : Un certificat X.509 en format PEM utilisé pour la validation de signature.

---

## 🔗 Processus de Validation
1. 📂 **Hash du document** :
   - Le contenu du PDF est extrait et haché en utilisant SHA-256.
2. 🔑 **Chargement du certificat** :
   - Le certificat de signature (`sigcert.pem`) est chargé et utilisé pour extraire la clé publique.
3. ✅ **Validation de la signature** :
   - La signature numérique est comparée à l'empreinte hachée du document.
4. 🔍 **Vérification de la chaîne de certificats** :
   - Les certificats sont validés dans l'ordre, jusqu'à l'autorité racine.
5. 📜 **Stockage et confirmation** :
   - Si tout est validé, le document est stocké comme étant signé et l'information est enregistrée.

---

## 🔒 Sécurité et Protection
- **Utilisation de certificats X.509** pour garantir l’authenticité des signatures.
- **Chiffrement RSA avec SHA-256** pour assurer l’intégrité des documents signés.
- **Stockage sécurisé** des certificats et signatures.
- **Vérification rigoureuse des signatures et de la chaîne de certificats** pour éviter toute falsification.

---

## 🚀 Conclusion
Cette architecture garantit un niveau élevé de sécurité pour la signature et la validation des documents numériques. Grâce à l’utilisation de certificats, de hachage et de signatures RSA, l’application assure l’authenticité et l’intégrité des documents traités.


---

 
