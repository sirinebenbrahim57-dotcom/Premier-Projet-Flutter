import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'views/liste_employes_view.dart';
import 'views/ajouter_employe.dart';
import 'firebase_option.dart'; // généré par FlutterFire CLI

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // Firebase config
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIRH Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => ListeEmployesView(), // page liste des employés
        '/addEmploye': (context) => const AjouterEmployeView(), // page ajout
      },
    );
  }
}
