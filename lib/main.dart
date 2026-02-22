
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:qtap_attandance/app.dart';
import 'package:qtap_attandance/core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setup();
  await dotenv.load(fileName: ".env");
  runApp( MyApp());
}