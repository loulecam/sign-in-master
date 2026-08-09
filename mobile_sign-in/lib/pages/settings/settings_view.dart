import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mobile_sign_in/components/atoms/colors.dart';
import 'package:mobile_sign_in/components/atoms/rounded_container.dart';import 'package:mobile_sign_in/model/mvvm/widget_event_observer.dart';
import 'package:mobile_sign_in/pages/settings/settings_view_model.dart';

class SettingsView extends StatefulWidget {
  static String route = '/settings';

  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends WidgetEventObserver<SettingsView> {
  final SettingsViewModel viewModel = SettingsViewModel();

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
                padding: const EdgeInsets.all(50),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RoundedContainer(
                        child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            InkWell(
                              child: const Icon(Icons.arrow_back),
                              onTap: () => viewModel.goBack(),
                            ),
                            Text("Paramètres", style: Theme.of(context).textTheme.displayMedium),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Suppression", style: Theme.of(context).textTheme.displaySmall),
                                  Text("Supprimer les données de reconnaissance faciale pour redémarrer la configuration",
                                      style: Theme.of(context).textTheme.bodyMedium),
                                ],
                              ),
                            ),
                            IconButton(
                                onPressed: viewModel.resetData,
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                )),
                          ],
                        ),
                      ],
                    )),
                  ],
                ))));
  }
}
