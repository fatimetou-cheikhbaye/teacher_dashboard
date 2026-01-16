import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/students_page.dart';
import 'pages/history_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Teacher App',
      theme: ThemeData(
        useMaterial3: true,
        // Thème global Vert
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
        ),
      ),
      home: const TeacherHome(),
    );
  }
}

class TeacherHome extends StatefulWidget {
  const TeacherHome({super.key});

  @override
  State<TeacherHome> createState() => _TeacherHomeState();
}

class _TeacherHomeState extends State<TeacherHome> {
  int _selectedIndex = 0;

  // Pages temporaires pour tester (Remplacez par vos vraies pages)
  final List<Widget> _pages = [
    DashboardPage(),
    StudentsPage(),
    HistoryPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2E7D32);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      // Important : extendBody permet à la barre flottante de ne pas pousser le contenu
      extendBody: true,
      
      body: _pages[_selectedIndex],

      bottomNavigationBar: _buildBottomBar(primaryGreen),
    );
  }

  Widget _buildBottomBar(Color activeColor) {
    return Container(
      height: 70, // Hauteur contrôlée
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 25), // Flottant
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: activeColor,
          unselectedItemColor: Colors.grey[400],
          elevation: 0,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          selectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: "Accueil"),
            BottomNavigationBarItem(icon: Icon(Icons.group_rounded), label: "Étudiants"),
            BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: "Historique"),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profil"),
          ],
        ),
      ),
    );
  }
}