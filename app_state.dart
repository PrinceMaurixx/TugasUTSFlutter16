import 'package:flutter/material.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  bool isDarkMode = false;
  bool isLoggedIn = false;

  // User dengan data SKS
  User user = User(
    name: 'Maurix Ashabira Thaulana',
    nim: '23670016',
    prodi: 'Teknik Informatika',
    semester: '5',
    email: 'maurix@kampus.ac.id',
    totalSks: 110,
    completedSks: 76,
  );

  void toggleDarkMode() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  void login() {
    isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }
}
