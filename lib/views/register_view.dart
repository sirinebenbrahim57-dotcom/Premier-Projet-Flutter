//cree un compte
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';

// Déclaration de la page RegisterView, qui est un StatefulWidget
class RegisterView extends StatefulWidget {
  @override
  State<RegisterView> createState() => _RegisterViewState();
}

// Etat associé à RegisterView
class _RegisterViewState extends State<RegisterView> {
  // Contrôleurs pour récupérer le texte des champs Email et Mot de passe
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  // Rôle sélectionné par défaut
  String role = "employe";

  // Booléen pour afficher le loader pendant l'enregistrement
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    // Récupération du AuthController via Provider
    final auth = Provider.of<AuthController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text("Créer un compte")), // Barre en haut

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

            SizedBox(height: 12), // Espace vertical

            // Dropdown pour choisir le rôle de l'utilisateur
            DropdownButtonFormField(
              value: role, // Valeur initiale
              items: const [ // Liste des options
                DropdownMenuItem(value: "rh", child: Text("RH Admin")),
                DropdownMenuItem(value: "manager", child: Text("Manager")),
                DropdownMenuItem(value: "employe", child: Text("Employé")),
              ],
              onChanged: (value) => setState(() => role = value!), // Met à jour le rôle
              decoration: InputDecoration(border: OutlineInputBorder()), // Bordure du champ
            ),

            SizedBox(height: 20), // Espace vertical

            // Si loading est vrai, on affiche un loader, sinon le bouton
            loading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      setState(() => loading = true); // Active le loader

                      // Appel de la fonction register dans AuthController
                      final err = await auth.register(
                        emailCtrl.text.trim(), // Email nettoyé
                        passCtrl.text.trim(),  // Mot de passe nettoyé
                        role,                   // Rôle choisi
                      );

                      setState(() => loading = false); // Désactive le loader

                      // Si une erreur est renvoyée, on l'affiche avec SnackBar
                      if (err != null) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(err)));
                        return;
                      }

                      // Si tout est bon, on revient à l'écran précédent
                      Navigator.pop(context);
                    },
                    child: Text("Créer le compte"), // Texte du bouton
                  ),
          ],
        ),
      ),
    );
  }
}
