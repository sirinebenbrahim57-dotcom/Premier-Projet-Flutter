// lib/models/user.dart
class AppUser {
  final String id;
  final String email;
  final String name;
  final String role; // 'admin', 'manager', 'employee'
  final String? department;
  final String? phone;
  final String? address;

  AppUser({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.department,
    this.phone,
    this.address,
  });

  // Recevoir le map + id du document (habituellement uid)
  factory AppUser.fromFirestore(Map<String, dynamic> data, String id) {
    return AppUser(
      id: id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      role: data['role'] ?? 'employee',
      department: data['department'],
      phone: data['phone'],
      address: data['address'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'name': name,
      'role': role,
      'department': department,
      'phone': phone,
      'address': address,
      // N'encode pas l'id comme champ principal si tu utilises doc id = uid
    };
  }

  AppUser copyWith({
    String? id,
    String? email,
    String? name,
    String? role,
    String? department,
    String? phone,
    String? address,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      department: department ?? this.department,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}
