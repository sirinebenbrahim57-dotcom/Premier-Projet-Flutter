// lib/widgets/employe_tile.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/employe.model.dart';
import '../controllers/employe_controller.dart';
import '../views/liste_employe.dart';
import '../views/fiche_employe_view.dart';

class EmployeTile extends StatelessWidget {
  final Employe employe;
  const EmployeTile({super.key, required this.employe});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EmployeController>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: ListTile(
        title: Text('${employe.nom} ${employe.prenom}'),
        subtitle: Text(employe.email),
        trailing: PopupMenuButton<String>(
          onSelected: (v) async {
            if (v == 'modifier') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AjouterModifierEmployeView(employe: employe),
                ),
              );
            } else if (v == 'supprimer') {
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('Supprimer'),
                  content: Text('Voulez-vous supprimer ${employe.nom}?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('Annuler'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text('Supprimer'),
                    ),
                  ],
                ),
              );
              if (ok == true) {
                try {
                  await controller.supprimerEmploye(employe.id!);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Supprimé')));
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Erreur: $e')));
                }
              }
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'ouvrir', child: Text('Ouvrir')),
            PopupMenuItem(value: 'modifier', child: Text('Modifier')),
            PopupMenuItem(value: 'supprimer', child: Text('Supprimer')),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FicheEmployeView(employeId: employe.id!),
            ),
          );
        },
      ),
    );
  }
}
