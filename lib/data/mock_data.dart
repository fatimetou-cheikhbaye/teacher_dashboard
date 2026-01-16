class MockData {

  // Enseignant
  static const teacher = {
    "id": 10,
    "name": "Md Salem",
    "email": "teacher@email.com",
  };

  // Séances (nouveau schéma)
  static const seances = [
    {
      "id_seance": 1,
      "date_seance": "2025-01-15",        // DATE_SEANCE
      "heure_debut": "08:00",             // HEURE_DEBUT
      "heure_fin": "10:00",               // HEURE_FIN
      "module": "Base de données",        // Nom du module (pour l'affichage)
      "id_enseignant": 10,                // ID enseignant
      "id_matiere": 101,                  // ID matière
      "id_salle": 5,                       // ID salle
      "qr_code": "ABC123XYZ",             // QR temporaire/mock
      "qr_expiration": "2025-01-15 10:00", // expiration du QR
    },
    {
      "id_seance": 2,
      "date_seance": "2025-01-16",
      "heure_debut": "10:00",
      "heure_fin": "12:00",
      "module": "Sécurité",
      "id_enseignant": 10,
      "id_matiere": 102,
      "id_salle": 6,
      "qr_code": "XYZ456ABC",
      "qr_expiration": "2025-01-16 12:00",
    },
  ];

  // Étudiants
  static const List<Map<String, dynamic>> students = [
    {"id": 1, "name": "Md Salem", "present": true},
    {"id": 2, "name": "Sara Ahmedou", "present": false},
    {"id": 3, "name": "Khaled Md", "present": true},
    {"id": 4, "name": "Mariem Ali", "present": true},
    {"id": 5, "name": "Fatimetou Zahra", "present": false},
    {"id": 6, "name": "Oumar Sy", "present": true},
  ];

  // Historique (ajuster avec module, date, présent)
  static const history = [
    {"date": "2025-01-05", "module": "Base de données", "present": 18},
    {"date": "2025-01-03", "module": "Base de données", "present": 20},
    {"date": "2024-12-28", "module": "Base de données", "present": 17},
  ];
}
