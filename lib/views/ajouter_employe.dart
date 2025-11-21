import 'package:flutter/material.dart';
import '../controllers/employe_controller.dart';
import '../models/employe.model.dart';

class AjouterEmployeView extends StatefulWidget {
  const AjouterEmployeView({super.key});

  @override
  State<AjouterEmployeView> createState() => _AjouterEmployeViewState();
}

class _AjouterEmployeViewState extends State<AjouterEmployeView> {
  final _formKey = GlobalKey<FormState>();
  final EmployeController controller = EmployeController();

  // Champs du formulaire
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();
  final TextEditingController adresseController = TextEditingController();
  final TextEditingController contratTypeController = TextEditingController();
  final TextEditingController salaireController = TextEditingController();
  DateTime? contratDateDebut;

  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    emailController.dispose();
    telephoneController.dispose();
    adresseController.dispose();
    contratTypeController.dispose();
    salaireController.dispose();
    super.dispose();
  }

  // Sélecteur de date
  Future<void> pickDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() {
        contratDateDebut = date;
      });
    }
  }

  void submit() async {
    if (_formKey.currentState!.validate()) {
      final employe = Employe(
        nom: nomController.text.trim(),
        prenom: prenomController.text.trim(),
        email: emailController.text.trim(),
        telephone: telephoneController.text.trim(),
        adresse: adresseController.text.trim(),
        contratType: contratTypeController.text.trim(),
        contratDateDebut: contratDateDebut,
        salaire: double.tryParse(salaireController.text.trim()) ?? 0.0,
      );

      await controller.ajouterEmploye(employe);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Employé ajouté avec succès !")),
      );
      Navigator.pop(context); // retour à la liste
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un Employé")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nomController,
                decoration: const InputDecoration(labelText: "Nom"),
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              TextFormField(
                controller: prenomController,
                decoration: const InputDecoration(labelText: "Prénom"),
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              TextFormField(
                controller: telephoneController,
                decoration: const InputDecoration(labelText: "Téléphone"),
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              TextFormField(
                controller: adresseController,
                decoration: const InputDecoration(labelText: "Adresse"),
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              TextFormField(
                controller: contratTypeController,
                decoration: const InputDecoration(labelText: "Type de contrat"),
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      contratDateDebut != null
                          ? "Début du contrat: ${contratDateDebut!.toLocal().toString().split(' ')[0]}"
                          : "Sélectionnez la date de début",
                    ),
                  ),
                  TextButton(
                    onPressed: () => pickDate(context),
                    child: const Text("Choisir"),
                  ),
                ],
              ),
              TextFormField(
                controller: salaireController,
                decoration: const InputDecoration(labelText: "Salaire"),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? "Obligatoire" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: submit,
                child: const Text("Ajouter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
