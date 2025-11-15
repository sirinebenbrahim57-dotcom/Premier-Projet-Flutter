import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  AppUser? _currentUser;
  bool _isLoading = false;

  AppUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  // Connexion
  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      var user = await _authService.signInWithEmail(email, password);
      if (user != null) {
        _currentUser = await _authService.getUserData(user.uid);
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      print("Erreur provider: $e");
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  // Mise à jour du profil
  Future<void> updateProfile(Map<String, dynamic> data) async {
    if (_currentUser == null) return;

    await _authService.updateUserData(_currentUser!.id, data);

    // Mettre à jour localement
    _currentUser = AppUser(
      id: _currentUser!.id,
      email: _currentUser!.email,
      name: _currentUser!.name,
      role: _currentUser!.role,
      department: _currentUser!.department,
      phone: data["phone"] ?? _currentUser!.phone,
      address: data["address"] ?? _currentUser!.address,
    );

    notifyListeners();
  }

  // Déconnexion
  Future<void> signOut() async {
    await _authService.signOut();
    _currentUser = null;
    notifyListeners();
  }
}
