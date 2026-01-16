import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class StudentsPage extends StatelessWidget {
  const StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2E7D32);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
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
        title: const Column(
          children: [
            Text(
              "LISTE DES ÉTUDIANTS",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Suivi des présences en temps réel",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: Column(
        children: [
          // Section Statistiques Améliorée
          _buildEnhancedStats(primaryGreen),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              physics: const BouncingScrollPhysics(),
              itemCount: MockData.students.length,
              itemBuilder: (context, index) {
                final student = MockData.students[index];
                return _buildStudentCard(student, primaryGreen);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedStats(Color primary) {
    final total = MockData.students.length;
    final presents = MockData.students.where((s) => s["present"] == true).length;
    final absents = total - presents;
    final double percent = total > 0 ? (presents / total) : 0;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _statCard("Total", total.toString(), Icons.people_outline, const Color.fromARGB(255, 91, 41, 5))),
              const SizedBox(width: 12),
              Expanded(child: _statCard("Présents", presents.toString(), Icons.check_circle_outline, primary)),
              const SizedBox(width: 12),
              Expanded(child: _statCard("Absents", absents.toString(), Icons.cancel_outlined, const Color.fromARGB(255, 91, 41, 5))),
            ],
          ),
          const SizedBox(height: 20),
          // Barre de progression visuelle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Taux de présence", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey)),
                  Text("${(percent * 100).toInt()}%", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: primary)),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: percent,
                  minHeight: 8,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.1), width: 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color)),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildStudentCard(Map<String, dynamic> student, Color primary) {
    bool isPresent = student["present"] == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: isPresent ? primary.withOpacity(0.1) : Colors.grey[100],
          child: Text(
            student["name"].toString().substring(0, 1).toUpperCase(),
            style: TextStyle(color: isPresent ? primary : Colors.grey, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          student["name"].toString(),
          style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
        ),
        subtitle: Text(
          "Matricule: #${1000 + MockData.students.indexOf(student)}",
          style: TextStyle(fontSize: 12, color: Colors.grey[500]),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isPresent ? primary : const Color.fromARGB(255, 91, 41, 5).withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            isPresent ? "Présent" : "Absent",
            style: TextStyle(
              color: isPresent ? Colors.white : const Color.fromARGB(255, 91, 41, 5),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}