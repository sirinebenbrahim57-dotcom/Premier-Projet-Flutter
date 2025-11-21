//page d'affichage quand on est connecte
import 'package:flutter/material.dart'; // Import de Flutter pour utiliser les widgets et le design de l'application
import 'package:provider/provider.dart'; //Import de Provider pour gérer l'état de l'application (AuthController ici)
import '../controllers/auth_controller.dart'; // Import du contrôleur d'authentification
import 'fiche_employe_view.dart'; // Import des pages de l'application
import 'demandes_conges_view.dart';

class DashboardView extends StatelessWidget {
  // Déclaration de la page DashboardView, qui est stateless (pas d'état interne)

  // ID de l'employé, optionnel (nullable)
  final String?
  employeId; // Si nécessaire, vous pouvez le passer depuis l'écran précédent

  DashboardView({
    this.employeId,
  }); // Constructeur de DashboardView avec paramètre optionnel employeId

  @override
  Widget build(BuildContext context) {
    // Méthode build qui construit l'interface
    final auth = Provider.of<AuthController>(
      context,
    ); // Récupération de l'instance d'AuthController via Provider

    return FutureBuilder(
      // FutureBuilder : widget qui attend une future (ici getUserRole) pour afficher le contenu
      future: auth.getUserRole(
        auth.user!.uid,
      ), // Appel pour récupérer le rôle de l'utilisateur
      builder: (context, snapshot) {
        // Si les données ne sont pas encore chargées, on affiche un loader
        if (!snapshot.hasData) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ), // Cercle de chargement
          );
        }
        final role = snapshot
            .data; // Quand les données sont chargées, on récupère le rôle
        return Scaffold(
          // Scaffold : structure principale de l'écran
          appBar: AppBar(
            // Barre du haut de l'application
            title: Text(
              "Dashboard - $role",
            ), // Titre avec le rôle de l'utilisateur
            actions: [
              // Bouton de déconnexion
              IconButton(
                icon: Icon(Icons.logout), // Icône logout
                onPressed: () => auth
                    .logout(), // Appelle la fonction logout de AuthController
              ),
            ],
          ),
          // Corps de la page
          body: ListView(
            children: [
              // Premier élément de la liste : Fiche employé
              ListTile(
                leading: Icon(Icons.person), // Icône devant le texte
                title: Text("Fiche employé"), // Texte
                onTap: () {
                  // Action quand l'utilisateur clique
                  if (employeId != null) {
                    // Vérifie si l'ID de l'employé est fourni
                    Navigator.push(
                      // Navigation vers la page FicheEmployeView
                      context,
                      MaterialPageRoute(
                        builder: (_) => FicheEmployeView(
                          employeId: employeId!,
                        ), // Passe l'ID
                      ),
                    );
                  } else {
                    // Si l'ID est manquant, afficher un message
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("EmployeId manquant !"),
                      ), // Message d'erreur
                    );
                  }
                },
              ),

              if (role ==
                  "rh") // Si le rôle de l'utilisateur est "rh", afficher le bouton Dashboard RH
                ListTile(
                  leading: Icon(Icons.dashboard), // Icône dashboard
                  title: Text("Dashboard RH"), // Texte
                  onTap: () {
                    // TODO : Ajouter la navigation vers le dashboard RH
                  },
                ),

              // Si le rôle est "manager", afficher le bouton Gestion équipe
              if (role == "manager")
                ListTile(
                  leading: Icon(Icons.supervisor_account), // Icône équipe
                  title: Text("Gestion équipe"), // Texte
                  onTap: () {
                    // TODO: Ajouter la navigation vers la gestion d'équipe
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
