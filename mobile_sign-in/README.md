# mobile_sign_in

Projet mobile SignIn. Le projet permet de s'authentifier à partir d'un appareil android.

## Dépendances requises

- Flutter 3.24.3
- Android studio 2024.2
- Java 17

## Lancement de l'application

### Avec serveur 

`flutter run -t ./lib/main_live.dart`

### Sans serveur

`flutter run -t ./lib/main_dummy.dart`

-> Attention, cela veut dire que le document n'est pas vraiment signé. Cette version permet seulement de faire "comme si" on l'avait signé et qu'on avait reçu la réponse.

## Comportement de l'application

Au démarrage de l'application, il est demandé de s'enregistrer une première fois. Cela permet d'initialiser le système d'authentification.

Lorsqu'un utilisateur essaie de signer un document, l'application va allumer la caméra pour authentifier l'utilisateur. Lorsqu'il est authentifié, le hashé reçu par le serveur est signé par l'appareil grâce à un certificat local. Il est ensuite envoyer au serveur pour vérification.

-> L'authentification de l'utilisateur reste active pendant 5 minutes. Cela permet de signer plusieurs documents à la fois.