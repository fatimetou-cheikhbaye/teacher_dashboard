import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // État pour basculer entre affichage et édition
  bool _isEditing = false;

  // Déclaration des contrôleurs
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    
    // CORRECTION DE L'ERREUR : 
    // On convertit explicitement en String et on gère le cas 'null' avec ??
    _nameController = TextEditingController(
      text: MockData.teacher["name"]?.toString() ?? ""
    );
    
    _emailController = TextEditingController(
      text: MockData.teacher["email"]?.toString() ?? ""
    );
  }

  @override
  void dispose() {
    // Toujours libérer les contrôleurs pour éviter les fuites de mémoire
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2E7D32);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 90,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryGreen, Color(0xFF4CAF50)],
            ),
          ),
        ),
        title: const Text(
          "MON PROFIL",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 18,
            letterSpacing: 1.5,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 10),
            
            // --- AVATAR ---
            const Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xFFE8F5E9),
                child: Icon(Icons.person, size: 75, color: primaryGreen),
              ),
            ),
            const SizedBox(height: 15),

            // --- ID (LECTURE SEULE) ---
            Text(
              "Enseignant ID: ${MockData.teacher['id']}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 30),

            // --- BOÎTE D'INFORMATIONS ---
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileTile(
                    icon: Icons.person_rounded,
                    label: "Nom Complet",
                    controller: _nameController,
                    isEditable: _isEditing,
                  ),
                  const Divider(height: 1, indent: 65),
                  _buildProfileTile(
                    icon: Icons.alternate_email_rounded,
                    label: "Adresse Email",
                    controller: _emailController,
                    isEditable: _isEditing,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- BOUTON D'ACTION ---
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    if (_isEditing) {
                      // Sauvegarde locale dans MockData (Simulation)
                      MockData.teacher["name"] = _nameController.text;
                      MockData.teacher["email"] = _emailController.text;
                    }
                    _isEditing = !_isEditing;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isEditing ? Colors.orange[700] : primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: Icon(_isEditing ? Icons.check_circle_outline : Icons.edit_note_rounded),
                label: Text(
                  _isEditing ? "ENREGISTRER" : "MODIFIER LE PROFIL",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String label,
    required TextEditingController controller,
    required bool isEditable,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32)),
        ),
        title: Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600),
        ),
        subtitle: isEditable
            ? TextField(
                controller: controller,
                autofocus: true,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 5),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.green)),
                ),
              )
            : Text(
                controller.text,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
      ),
    );
  }
}