// lib/views/fiche_employe_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/employe_controller.dart';
import '../models/employe.model.dart';
import 'liste_employe.dart';

class FicheEmployeView extends StatelessWidget {
  final String employeId;
  const FicheEmployeView({super.key, required this.employeId});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EmployeController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text('Fiche employé')),
      body: FutureBuilder<Employe?>(
        future: controller.getEmployeById(employeId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text('Erreur: ${snapshot.error}'));
          final e = snapshot.data;
          if (e == null) return Center(child: Text('Employé introuvable'));

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                ListTile(title: Text('${e.nom} ${e.prenom}'), leading: Icon(Icons.person, size: 40)),
                Divider(),
                ListTile(title: Text('Email'), subtitle: Text(e.email)),
                ListTile(title: Text('Téléphone'), subtitle: Text(e.telephone)),
                ListTile(title: Text('Adresse'), subtitle: Text(e.adresse)),
                ListTile(title: Text('Contrat'), subtitle: Text('${e.contratType} - ${e.contratDateDebut != null ? e.contratDateDebut!.toLocal().toIso8601String().split('T').first : '—'}')),
                ListTile(title: Text('Salaire'), subtitle: Text('${e.salaire}')),
                Divider(),
                Text('Documents', style: TextStyle(fontWeight: FontWeight.bold)),
                ...e.documents.map((d) => ListTile(
                  leading: Icon(Icons.picture_as_pdf),
                  title: Text(d.split('/').last),
                  onTap: () {
                    // ouvrir URL (tu peux utiliser url_launcher)
                  },
                )),
                SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AjouterModifierEmployeView(employe: e))),
                  icon: Icon(Icons.edit),
                  label: Text('Modifier'),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
