// lib/views/conges/demandes_conges_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/conges_controller.dart';

class DemandesCongesView extends StatefulWidget {
  const DemandesCongesView({super.key});

  @override
  State<DemandesCongesView> createState() => _DemandesCongesViewState();
}

class _DemandesCongesViewState extends State<DemandesCongesView> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadConges();
  }

  Future<void> _loadConges() async {
    final controller = Provider.of<CongesController>(context, listen: false);
    await controller.fetchDemandesConges();
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<CongesController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Demandes de Congés"),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : controller.demandes.isEmpty
              ? const Center(
                  child: Text(
                    "Aucune demande trouvée",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: controller.demandes.length,
                  itemBuilder: (context, index) {
                    final demande = controller.demandes[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      child: ListTile(
                        title: Text(
                          "${demande['nomEmploye']} — ${demande['type']}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Du ${demande['dateDebut']} au ${demande['dateFin']}",
                        ),
                        trailing: _buildStatus(demande['status']),
                      ),
                    );
                  },
                ),
    );
  }

  // Widget pour afficher l'état de la demande
  Widget _buildStatus(String status) {
    Color color;

    switch (status) {
      case "accepté":
        color = Colors.green;
        break;
      case "refusé":
        color = Colors.red;
        break;
      default:
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
