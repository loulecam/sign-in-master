import 'package:flutter/material.dart';
import 'package:mobile_sign_in/main.dart';
import 'package:mobile_sign_in/providers/dummy_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DummyProvider();
  runApp(const MyApp());
}
