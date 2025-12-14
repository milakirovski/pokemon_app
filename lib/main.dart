import 'package:flutter/material.dart';
import 'package:pokemon_app/screens/details.dart';
import 'package:pokemon_app/screens/home.dart';
import 'package:pokemon_app/screens/profile.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pokemon_app/screens/register.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokemon App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const RegisterPage(),
        "/home": (context) => const MyHomePage(title: 'Pokemon App'),
        "/details": (context) => const DetailsPage(),
        "/profile": (context) => ProfilePage(),
      },
    );
  }
}
