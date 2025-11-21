// On importe la bibliothèque Firestore pour utiliser Timestamp et interagir avec la base Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Déclaration de la classe Employe : un modèle pour représenter un employé
class Employe {
  String?
  id; // L'ID de l'employé dans Firestore (nullable car il peut être vide avant l'ajout)
  String nom; //// Nom de l'employé (obligatoire)
  String prenom;
  String email;
  String telephone;
  String adresse;
  String contratType;
  DateTime?
  contratDateDebut; // Date de début du contrat (nullable si non définie)
  double salaire;
  List<String>
  documents; // Liste des liens vers les documents de l'employé (CIN, CV…)
  // Constructeur pour créer un objet Employe
  Employe({
    this.id, // L'id peut être null si l'employé n'est pas encore dans Firestore
    required this.nom, // Nom obligatoire
    required this.prenom, // Prénom obligatoire
    required this.email, // Email obligatoire
    required this.telephone, // Téléphone obligatoire
    required this.adresse, // Adresse obligatoire
    required this.contratType, // Type de contrat obligatoire
    this.contratDateDebut, // La date de début peut être null
    required this.salaire, // Salaire obligatoire
    List<String>? documents, // Liste des documents peut être null
  })
    // Si aucun document n'est fourni, on initialise avec une liste vide
    : documents = documents ?? [];
  Map<String, dynamic> toMap() {
    //  // Méthode pour convertir un objet Employe en Map, afin de l'envoyer dans Firestore
    return {
      'nom': nom, // Nom de l'employé
      'prenom': prenom, // Prénom de l'employé
      'email': email, // Email de l'employé
      'telephone': telephone, // Téléphone de l'employé
      'adresse': adresse, // Adresse de l'employé
      'contratType': contratType, // Type de contrat
      // Si la date de début existe, on la convertit en Timestamp pour Firestore, sinon null
      'contratDateDebut': contratDateDebut != null
          ? Timestamp.fromDate(contratDateDebut!)
          : null,
      'salaire': salaire, // Salaire
      'documents': documents, // Liste des documents
    };
  }

  // Factory pour créer un objet Employe depuis un document Firestore
  factory Employe.froMmap(Map<String, dynamic> data, String id) {
    // On récupère la date depuis Firestore, qui est un Timestamp
    Timestamp? t = data['contratDateDebut'] as Timestamp?;

    // On retourne un nouvel objet Employe en remplissant tous les champs
    return Employe(
      id: id, // ID du document Firestore
      nom: data['nom'] ?? '', // Si nom absent, on met une chaîne vide
      prenom: data['prenom'] ?? '', // Même pour le prénom
      email: data['email'] ?? '', // Même pour email
      telephone: data['telephone'] ?? '', // Même pour téléphone
      adresse: data['adresse'] ?? '', // Même pour adresse
      contratType: data['contratType'] ?? '', // Même pour type de contrat
      contratDateDebut: t?.toDate(), // Convertir Timestamp en DateTime
      // Si salaire existe, convertir en double, sinon mettre 0.0
      salaire: (data['salaire'] != null)
          ? (data['salaire'] as num).toDouble()
          : 0.0,
      // Convertir la liste de documents depuis Firestore en List<String>, ou liste vide si null
      documents: List<String>.from(data['documents'] ?? []),
    );
  }
}
