import 'package:flutter/material.dart';
import 'package:mobile_sign_in/components/atoms/colors.dart';
import 'package:mobile_sign_in/components/atoms/rounded_container.dart';
import 'package:mobile_sign_in/model/class/person.dart';
import 'package:mobile_sign_in/model/mvvm/widget_event_observer.dart';
import 'package:mobile_sign_in/pages/main/main_view_model.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends WidgetEventObserver<MainView> {
  MainViewModel viewModel = MainViewModel();
  SignStatus savedSignStatus = SignStatus.LOADING;
  bool inAnimation = false;

  @override
  void initState() {
    super.initState();
    viewModel.subscribe(this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: SignInColors.blue,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Padding(
            padding: EdgeInsets.all(50),
            child: switch (viewModel.uiState) {
              MainViewModelLoading() => _buildDefault(),
              MainViewModelError(message: var message) => _buildError(message),
              MainViewModelLoaded(person: var person, authenticated: var isAuthenticated, signStatus: var signStatus) =>
                (person == null) ? _buildNeedRegistration() : _buildPerson(person, isAuthenticated, signStatus),
              null => throw UnimplementedError(),
            }),
      ),
    );
  }

  Widget _buildError(String error) {
    return Center(
      child: RoundedContainer(
        child: Text(error),
      ),
    );
  }

  Widget _buildDefault() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          RoundedContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/sign_in_logo.png"),
              ],
            ),
          ),
          SizedBox(height: 20),
          CircularProgressIndicator(),
        ],
      ),
    );
  }

  Widget _buildNeedRegistration() {
    return Center(
      child: RoundedContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Bienvenue !", style: Theme.of(context).textTheme.displaySmall),
            SizedBox(height: 10),
            Text("Commencez par vous enregistrer pour utiliser l'application !",
                style: Theme.of(context).textTheme.bodyLarge),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    viewModel.register();
                  },
                  child: Text("S'enregistrer"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _buildPerson(Person person, bool isAuthenticated, SignStatus status) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(child: _buildAuthenticatedContainer(isAuthenticated)),
              SizedBox(width: 10),
              _buildSettingsContainer(),
            ],
          ),
          SizedBox(height: 20),
          _buildSignature(status)
        ],
      ),
    );
  }

  Widget _buildSignature(SignStatus status) {
    if (status != savedSignStatus) {
      inAnimation = true;
      savedSignStatus = status;
      Future.delayed(Duration(milliseconds: 400), () {
        setState(() {
          inAnimation = false;
        });
      });
    }
    return InkWell(
      onTap: () {
        if (status == SignStatus.SIGNATURE) {
          viewModel.signature();
        }
        if (status == SignStatus.NO_SIGNATURE) {
          viewModel.getSignature();
        }
      },
      child: RoundedContainer(
          child: AnimatedOpacity(opacity: inAnimation ? 0: 1, duration: Duration(milliseconds: 200), child: AnimatedSize(
              curve: Curves.easeOutBack,
              duration: Duration(milliseconds: 400),
              child: inAnimation ? SizedBox(height: 10, width: double.maxFinite) : switch (status) {
                SignStatus.LOADING => _buildLoadingSignature(),
                SignStatus.PROCESSING_SIGNATURE => _buildProcessingSignature(),
                SignStatus.SIGNATURE => _buildSignatureContainer(),
                SignStatus.NO_SIGNATURE => _buildNoSignatureContainer(),
                SignStatus.SIGNED => _buildSignedContainer(),
                SignStatus.ERROR => _buildSignatureErrorContainer(),
              }))),
    );
  }

  Widget _buildLoadingSignature() {
    return Row(
      children: [
        CircularProgressIndicator(),
        SizedBox(width: 20),
        Text("Chargement...", style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }

  Widget _buildProcessingSignature() {
    return Row(
      children: [
        CircularProgressIndicator(),
        SizedBox(width: 20),
        Text("Signature en cours", style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }

  Widget _buildSignatureContainer() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Signature", style: Theme.of(context).textTheme.headlineMedium),
              Text(
                "Un document est en attente de signature. Appuyez pour signer.",
                style: Theme.of(context).textTheme.bodyLarge,
              )
            ],
          ),
        ),
        SizedBox(width: 10),
        Icon(Icons.arrow_right),
      ],
    );
  }

  Widget _buildNoSignatureContainer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: Text("Rien à signer", style: Theme.of(context).textTheme.headlineMedium)),
            Icon(Icons.refresh, size: 34,),
          ],
        ),
        SizedBox(height: 10),
        Text("Aucun document en attente. Faites une pause et relaxez-vous !",
            style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }

  Widget _buildSignedContainer() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Text("Document signé", style: Theme.of(context).textTheme.headlineMedium),
        ),
        SizedBox(width: 10),
        Icon(
          Icons.check,
          color: Colors.green,
        ),
      ],
    );
  }

  Widget _buildSignatureErrorContainer() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Text("Une erreur est survenue", style: Theme.of(context).textTheme.headlineMedium),
        ),
        SizedBox(width: 10),
        Icon(
          Icons.bug_report,
          color: Colors.red,
        ),
      ],
    );
  }

  Widget _buildAuthenticatedContainer(bool isAuthenticated) {
    return InkWell(
      onTap: () {
        viewModel.authenticate();
      },
      child: RoundedContainer(
          child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: Text("Authentification", style: Theme.of(context).textTheme.bodyLarge)),
          SizedBox(width: 10),
          Icon(isAuthenticated ? Icons.check : Icons.lock, color: isAuthenticated ? Colors.green : Colors.red),
        ],
      )),
    );
  }

  Widget _buildSettingsContainer() {
    return InkWell(
        onTap: () {
          viewModel.settings();
        },
        child: RoundedContainer(
          child: Icon(Icons.settings),
        ));
  }
}
