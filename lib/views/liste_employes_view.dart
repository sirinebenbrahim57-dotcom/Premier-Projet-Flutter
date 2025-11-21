// lib/views/liste_employes_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/employe_controller.dart';
import '../models/employe.model.dart';
import 'liste_employe.dart';
import '../widgets/employe_tile.dart';

class ListeEmployesView extends StatelessWidget {
  const ListeEmployesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EmployeController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text('Employés'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: _EmployeSearch(controller),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<List<Employe>>(
        stream: controller.getEmployesStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return Center(child: Text('Erreur: ${snapshot.error}'));
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());

          final list = snapshot.data ?? [];
          if (list.isEmpty) return Center(child: Text('Aucun employé trouvé'));

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final e = list[i];
              return EmployeTile(employe: e);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AjouterModifierEmployeView()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class _EmployeSearch extends SearchDelegate {
  final EmployeController controller;
  _EmployeSearch(this.controller);

  @override
  List<Widget>? buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(icon: Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    icon: Icon(Icons.arrow_back),
    onPressed: () => close(context, null),
  );

  @override
  Widget buildResults(BuildContext context) {
    return StreamBuilder<List<Employe>>(
      stream: controller.rechercherEmployes(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return Center(child: CircularProgressIndicator());
        final list = snapshot.data!;
        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, i) => EmployeTile(employe: list[i]),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) => Container();
}
