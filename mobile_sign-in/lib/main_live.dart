import 'package:flutter/material.dart';
import 'package:mobile_sign_in/main.dart';
import 'package:mobile_sign_in/providers/live_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LiveProvider('https://signin-api-secure.letourneur.net');
  runApp(const MyApp());
}
