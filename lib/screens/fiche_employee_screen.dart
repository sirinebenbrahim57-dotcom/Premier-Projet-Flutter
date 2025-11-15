import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class FicheEmployeeScreen extends StatefulWidget {
  @override
  _FicheEmployeeScreenState createState() => _FicheEmployeeScreenState();
}

class _FicheEmployeeScreenState extends State<FicheEmployeeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  bool _isEditing = false;
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text('Ma fiche employé'),
        backgroundColor: Colors.blue[700],
        actions: [
          if (!_isEditing && !_isSaving)
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () {
                setState(() {
                  _isEditing = true;
                  _phoneController.text = user?.phone ?? '';
                  _addressController.text = user?.address ?? '';
                });
              },
              tooltip: 'Modifier',
            ),
        ],
      ),
      body: _isSaving
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  // Carte informations personnelles
                  _buildInfoCard(
                    'Informations personnelles',
                    Icons.person,
                    Colors.blue,
                    [
                      _buildInfoItem('Nom complet', user?.name ?? 'Non renseigné'),
                      _buildInfoItem('Email', user?.email ?? 'Non renseigné'),
                      _buildInfoItem('Rôle', _getRoleText(user?.role ?? '')),
                      _buildInfoItem('Département', user?.department ?? 'Non renseigné'),
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Carte coordonnées (modifiable)
                  _buildInfoCard(
                    'Coordonnées',
                    Icons.contact_phone,
                    Colors.green,
                    _isEditing 
                        ? _buildEditableFields()
                        : [
                            _buildInfoItem('Téléphone', user?.phone ?? 'Non renseigné'),
                            _buildInfoItem('Adresse', user?.address ?? 'Non renseigné'),
                          ],
                  ),
                  
                  // Boutons d'édition
                  if (_isEditing) ...[
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _cancelEditing,
                            child: Text('Annuler'),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _saveChanges,
                            child: Text('Sauvegarder'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue[700],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildInfoCard(String title, IconData icon, Color color, List<Widget> children) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 120,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.grey[800]),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildEditableFields() {
    return [
      Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: 'Téléphone',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre téléphone';
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _addressController,
              decoration: InputDecoration(
                labelText: 'Adresse',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre adresse';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    ];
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

  void _cancelEditing() {
    setState(() {
      _isEditing = false;
    });
  }

  void _saveChanges() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSaving = true;
      });

      try {
        final authProvider = Provider.of<AuthProvider>(context, listen: false);
        
        await authProvider.updateProfile({
          'phone': _phoneController.text.trim(),
          'address': _addressController.text.trim(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Modifications sauvegardées avec succès'),
            backgroundColor: Colors.green,
          ),
        );
        
        setState(() {
          _isEditing = false;
          _isSaving = false;
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de la sauvegarde: $e'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }
}