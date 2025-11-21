// lib/controllers/conges_controller.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CongesController extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Liste locale des demandes (remplie via Firestore)
  List<Map<String, dynamic>> demandes = [];

  /// ===============================
  /// 🔹 Charger les demandes depuis Firestore
  /// ===============================
  Future<void> fetchDemandesConges() async {
    try {
      final query = await _db.collection("demandes_conges").get();

      demandes = query.docs.map((doc) {
        final data = doc.data();
        data["id"] = doc.id; // garder ID du document
        return data;
      }).toList();

      notifyListeners();
    } catch (e) {
      print("Erreur fetch conges : $e");
    }
  }

  /// ===============================
  /// 🔹 Ajouter une demande de congé
  /// ===============================
  Future<bool> ajouterDemandeConge({
    required String nomEmploye,
    required String type,
    required String dateDebut,
    required String dateFin,
  }) async {
    try {
      await _db.collection("demandes_conges").add({
        "nomEmploye": nomEmploye,
        "type": type,
        "dateDebut": dateDebut,
        "dateFin": dateFin,
        "status": "en attente",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await fetchDemandesConges();
      return true;
    } catch (e) {
      print("Erreur ajout conge : $e");
      return false;
    }
  }

  /// ===============================
  /// 🔹 Modifier le statut d’une demande
  /// ===============================
  Future<void> changerStatutDemande(
    String id,
    String nouveauStatus,
  ) async {
    try {
      await _db.collection("demandes_conges").doc(id).update({
        "status": nouveauStatus,
      });

      await fetchDemandesConges();
    } catch (e) {
      print("Erreur changement statut : $e");
    }
  }
}
