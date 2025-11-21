import 'package:flutter/material.dart';
import '../controllers/employe_controller.dart';
import '../models/employe.model.dart';
import 'fiche_employe_view.dart';

class EmployeesListView extends StatelessWidget {
  final EmployeController controller = EmployeController();

  EmployeesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liste des Employés")),

      // ==========================
      // STREAMBUILDER → liste live
      // ==========================
      body: StreamBuilder<List<Employe>>(
        stream: controller.getEmployes(), // ✅ CORRECTION ICI
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Aucun employé trouvé."));
          }

          final employes = snapshot.data!;

          return ListView.builder(
            itemCount: employes.length,
            itemBuilder: (context, index) {
              final e = employes[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text("${e.nom} ${e.prenom}"),
                  subtitle: Text(e.email),

                  // OUVRIR LA FICHE EMPLOYÉ
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FicheEmployeView(employeId: e.id!),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),

      // ==========================
      // BOUTON AJOUTER EMPLOYÉ
      // ==========================
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/addEmploye');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
