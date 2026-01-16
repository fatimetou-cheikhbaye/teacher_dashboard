import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2E7D32);
    const Color lightGreenBg = Color(0xFFF1F8E9);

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
              "HISTORIQUE",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Suivi des séances passées",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100), // Padding bas pour la nav bar
        child: MockData.history.isEmpty
            ? _buildEmptyState(primaryGreen)
            : ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: MockData.history.length,
                itemBuilder: (context, index) {
                  final session = MockData.history[index];
                  return _buildHistoryCard(session, primaryGreen, lightGreenBg);
                },
              ),
      ),
    );
  }

  Widget _buildEmptyState(Color color) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_toggle_off_rounded, size: 80, color: color.withOpacity(0.2)),
          const SizedBox(height: 16),
          const Text(
            "Aucune séance enregistrée",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> session, Color primary, Color lightBg) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Barre latérale colorée
              Container(width: 6, color: primary),
              
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      // Icone de session
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: lightBg,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Icon(Icons.school_rounded, color: primary),
                      ),
                      const SizedBox(width: 16),
                      
                      // Infos Module
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              session["module"]?.toString() ?? "Module inconnu",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.calendar_month_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(
                                  session["date"]?.toString() ?? "N/A",
                                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      // Badge de présence
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${session["present"]}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: primary,
                            ),
                          ),
                          const Text(
                            "Présents",
                            style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}