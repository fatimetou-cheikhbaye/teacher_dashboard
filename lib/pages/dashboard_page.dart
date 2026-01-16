import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../data/mock_data.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _formKey = GlobalKey<FormState>();

  final int idEnseignant = MockData.teacher["id"] as int;
  final String teacherName = MockData.teacher["name"] as String;

  int? selectedSeanceId;
  String? qrData;
  bool _isGenerating = false;

  // Définition de la palette Vert & Blanc
  static const Color primaryGreen = Color(0xFF2E7D32); // Vert soutenu
  static const Color accentGreen = Color(0xFF4CAF50);  // Vert plus vif
  static const Color lightGreenBg = Color(0xFFF1F8E9); // Blanc cassé vers le vert

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fond blanc pur
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 90,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryGreen, accentGreen],
            ),
          ),
        ),
        title: Column(
          children: [
            const Text(
              "TABLEAU DE BORD",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 5),
            Container(
              height: 3,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            )
          ],
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            const SizedBox(height: 25),
            _buildSelectionForm(),
            const SizedBox(height: 30),
            if (qrData != null) _buildQrCard(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primaryGreen.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: primaryGreen,
            child: const Icon(Icons.person, size: 35, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Enseignant",
                  style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 12),
                ),
                Text(
                  teacherName,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87),
                ),
                Text(
                  "ID: $idEnseignant",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: lightGreenBg, // Légère nuance pour séparer du fond blanc
        borderRadius: BorderRadius.circular(25),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            DropdownButtonFormField<int>(
              value: selectedSeanceId,
              isExpanded: true,
              dropdownColor: Colors.white,
              decoration: InputDecoration(
                labelText: "Sélectionner la séance",
                labelStyle: const TextStyle(color: primaryGreen),
                prefixIcon: const Icon(Icons.class_, color: primaryGreen),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
              items: MockData.seances.map((s) {
                return DropdownMenuItem<int>(
                  value: s["id_seance"] as int,
                  child: Text("${s["module"]} (${s["heure_debut"]})", style: const TextStyle(fontSize: 14)),
                );
              }).toList(),
              onChanged: (v) => setState(() => selectedSeanceId = v),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 0,
                ),
                onPressed: _isGenerating ? null : _handleGenerate,
                icon: _isGenerating 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.qr_code_scanner),
                label: Text(_isGenerating ? "Génération..." : "GÉNÉRER LE CODE", style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrCard() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: primaryGreen, width: 2),
      ),
      child: Column(
        children: [
          const Text(
            "CODE D'ACCÈS",
            style: TextStyle(color: primaryGreen, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
          const SizedBox(height: 20),
          QrImageView(
            data: qrData!,
            version: QrVersions.auto,
            size: 200,
            foregroundColor: primaryGreen, // QR Code en vert !
          ),
          const SizedBox(height: 20),
          const Divider(color: lightGreenBg, thickness: 2),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_clock, color: primaryGreen, size: 18),
              SizedBox(width: 8),
              Text(
                "Valide pendant 2 heures",
                style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _handleGenerate() async {
    if (_formKey.currentState!.validate() && selectedSeanceId != null) {
      setState(() => _isGenerating = true);
      await Future.delayed(const Duration(milliseconds: 800));
      final seance = MockData.seances.firstWhere((s) => s["id_seance"] == selectedSeanceId);
      setState(() {
        _isGenerating = false;
        qrData = '{"id_seance": ${seance["id_seance"]}, "module": "${seance["module"]}"}';
      });
    }
  }
}