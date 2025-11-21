//page de connexion
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import 'dashboard_view.dart';
import 'register_view.dart';

// Déclaration de la page LoginView, qui est un StatefulWidget
class LoginView extends StatefulWidget {
  @override
  State<LoginView> createState() => _LoginViewState();
}

// Etat associé à LoginView
class _LoginViewState extends State<LoginView> {
  // Contrôleurs pour récupérer le texte des champs Email et Mot de passe
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  // Booléen pour afficher le loader pendant la connexion
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    // Récupération du AuthController via Provider
    final auth = Provider.of<AuthController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text("Connexion")), // Barre en haut

      // Padding autour du contenu
      body: Padding(
        padding: const EdgeInsets.all(20),

        // Colonne pour empiler les widgets verticalement
        child: Column(
          children: [
            // Champ pour entrer l'email
            TextField(
              controller: emailCtrl, // Lien avec le controller
              decoration: InputDecoration(labelText: "Email"), // Label du champ
            ),

            SizedBox(height: 12), // Espace vertical

            // Champ pour entrer le mot de passe
            TextField(
              controller: passCtrl, // Lien avec le controller
              obscureText: true, // Masque le texte pour un mot de passe
              decoration: InputDecoration(labelText: "Mot de passe"), // Label
            ),

            SizedBox(height: 20), // Espace vertical

            // Si loading est vrai, on affiche un loader, sinon le bouton
            loading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      setState(() => loading = true); // Active le loader

                      // Appel de la fonction login dans AuthController
                      final error = await auth.login(
                        emailCtrl.text.trim(), // Email nettoyé
                        passCtrl.text.trim(),  // Mot de passe nettoyé
                      );

                      setState(() => loading = false); // Désactive le loader

                      // Si une erreur est renvoyée, on l'affiche avec SnackBar
                      if (error != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(error)),
                        );
                        return;
                      }

                      // Si tout est bon, on peut afficher un message dans la console
                      print('Login successful $error');

                      // Navigation vers DashboardView après connexion réussie
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => DashboardView()),
                      );
                    },
                    child: Text("Se connecter"), // Texte du bouton
                  ),

            // Bouton texte pour aller vers la page d'inscription
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterView()), // Navigue vers RegisterView
                );
              },
              child: Text("Créer un compte"), // Texte du bouton
            )
          ],
        ),
      ),
    );
  }
}
