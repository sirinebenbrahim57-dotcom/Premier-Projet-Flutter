import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/employe.model.dart';

class EmployeController {
  final CollectionReference _employesRef = FirebaseFirestore.instance
      .collection('employes');

  // =============================
  // AJOUTER UN NOUVEL EMPLOYÉ
  // =============================
  Future<void> ajouterEmploye(Employe employe) async {
    try {
      await _employesRef.add(employe.toMap());
    } catch (e) {
      print("Erreur lors de l'ajout : $e");
    }
  }

  // =============================
  // METTRE À JOUR UN EMPLOYÉ
  // =============================
  Future<void> mettreAJourEmploye(String id, Employe employe) async {
    try {
      await _employesRef.doc(id).update(employe.toMap());
    } catch (e) {
      print("Erreur lors de la mise à jour : $e");
    }
  }

  // =============================
  // SUPPRIMER UN EMPLOYÉ
  // =============================
  Future<void> supprimerEmploye(String id) async {
    try {
      await _employesRef.doc(id).delete();
    } catch (e) {
      print("Erreur lors de la suppression : $e");
    }
  }

  // =============================
  // RÉCUPÉRER TOUS LES EMPLOYÉS
  // =============================
  Stream<List<Employe>> getEmployes() {
    return _employesRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Employe.froMmap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // =============================
  // RÉCUPÉRER UN EMPLOYÉ PAR ID
  // =============================
  Future<Employe?> getEmployeParId(String id) async {
    try {
      DocumentSnapshot doc = await _employesRef.doc(id).get();
      if (doc.exists) {
        return Employe.froMmap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      print("Erreur lors de la récupération de l'employé : $e");
      return null;
    }
  }
}
