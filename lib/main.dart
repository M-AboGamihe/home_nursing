import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:home_nursing/firebase_options.dart';
import 'app/app.dart';
import 'core/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await initDependencies();

  runApp(const HomeNursingApp());
}
