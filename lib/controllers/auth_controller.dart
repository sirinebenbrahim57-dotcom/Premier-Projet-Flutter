import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// Définition de AuthController, qui permet de gérer l'authentification et l'état
class AuthController extends ChangeNotifier {
  // Instance de FirebaseAuth pour la connexion et l'inscription
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Instance de FirebaseFirestore pour stocker et récupérer des données
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Récupère l'utilisateur actuellement connecté (nullable)
  User? get user => _auth.currentUser;

  // 🔵 LOGIN
  // Fonction pour se connecter avec email et mot de passe
  Future<String?> login(String email, String password) async {
    try {
      // Essaie de se connecter avec FirebaseAuth
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null; // null = pas d'erreur
    } catch (e) {
      return e.toString(); // Retourne le message d'erreur si ça échoue
    }
  }

  // 🔵 REGISTER
  // Fonction pour créer un compte avec email, mot de passe et rôle
  Future<String?> register(String email, String password, String role) async {
    try {
      // Crée l'utilisateur dans FirebaseAuth
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Enregistrer l'utilisateur dans Firestore avec son rôle et la date de création
      await _db.collection("users").doc(cred.user!.uid).set({
        "email": email, // Email de l'utilisateur
        "role": role, // Rôle choisi (employé, manager, RH)
        "createdAt": Timestamp.now(), // Date de création
      });

      return null; // pas d'erreur
    } catch (e) {
      return e.toString(); // Retourne le message d'erreur si ça échoue
    }
  }

  // 🔵 GET USER ROLE
  // Fonction pour récupérer le rôle d'un utilisateur à partir de son UID
  Future<String?> getUserRole(String uid) async {
    // Récupère le document correspondant à l'utilisateur dans Firestore
    final doc = await _db.collection("users").doc(uid).get();

    // Retourne la valeur du champ "role", ou null si non trouvé
    return doc.data()?["role"];
  }

  // 🔵 LOGOUT
  // Fonction pour déconnecter l'utilisateur
  Future<void> logout() async {
    await _auth.signOut(); // Déconnecte l'utilisateur
  }
}
