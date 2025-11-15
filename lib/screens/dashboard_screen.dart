import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'fiche_employee_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text('Tableau de bord'),
        backgroundColor: Colors.blue[700],
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              _showLogoutDialog(context, authProvider);
            },
            tooltip: 'Déconnexion',
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête de bienvenue
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue[700],
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bienvenue, ${user?.name ?? ''}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                          SizedBox(height: 4),
                          Chip(
                            label: Text(
                              _getRoleText(user?.role ?? ''),
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: _getRoleColor(user?.role ?? ''),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            
            // Menu principal
            Text(
              'Menu principal',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 16),
            
            Expanded(
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                children: [
                  // Fiche employé - TOUJOURS DISPONIBLE
                  _buildDashboardItem(
                    'Ma fiche employé',
                    Icons.person,
                    Colors.green,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FicheEmployeeScreen(),
                        ),
                      );
                    },
                  ),
                  
                  // Gestion des congés - selon le rôle
                  if (user?.role == 'admin' || user?.role == 'manager')
                    _buildDashboardItem(
                      'Gestion des congés',
                      Icons.beach_access,
                      Colors.orange,
                      () {
                        _showComingSoon(context);
                      },
                    ),
                  
                  // Tableau de bord RH - ADMIN seulement
                  if (user?.role == 'admin')
                    _buildDashboardItem(
                      'Tableau de bord RH',
                      Icons.dashboard,
                      Colors.purple,
                      () {
                        _showComingSoon(context);
                      },
                    ),
                  
                  // Documents - TOUJOURS DISPONIBLE
                  _buildDashboardItem(
                    'Mes documents',
                    Icons.description,
                    Colors.red,
                    () {
                      _showComingSoon(context);
                    },
                  ),
                  
                  // Calendrier - selon le rôle
                  if (user?.role == 'admin' || user?.role == 'manager')
                    _buildDashboardItem(
                      'Calendrier',
                      Icons.calendar_today,
                      Colors.blue,
                      () {
                        _showComingSoon(context);
                      },
                    ),
                  
                  // Demandes - EMPLOYÉ seulement
                  if (user?.role == 'employee')
                    _buildDashboardItem(
                      'Mes demandes',
                      Icons.assignment,
                      Colors.teal,
                      () {
                        _showComingSoon(context);
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardItem(
      String title, IconData icon, Color color, Function onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => onTap(),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getRoleText(String role) {
    switch (role) {
      case 'admin':
        return 'Administrateur RH';
      case 'manager':
        return 'Manager';
      case 'employee':
        return 'Employé';
      default:
        return role;
    }
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'admin':
        return Colors.red;
      case 'manager':
        return Colors.orange;
      case 'employee':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Déconnexion'),
        content: Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              authProvider.signOut();
            },
            child: Text('Déconnexion', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Fonctionnalité en cours de développement...'),
        backgroundColor: Colors.blue[700],
      ),
    );
  }
}