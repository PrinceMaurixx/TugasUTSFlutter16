import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'profile_page.dart';
import 'data_kuliah_page.dart';
import 'settings_page.dart';
import 'schedule_page.dart';
import '../widgets/app_bar_widget.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      backgroundColor: appState.isDarkMode ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBarWidget(title: "Dashboard"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Selamat datang, ${appState.user.name}",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: appState.isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 20),

            // Statistik SKS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                sksCard("Total SKS", appState.user.totalSks.toString(), appState),
                sksCard("SKS Lulus", appState.user.completedSks.toString(), appState),
                sksCard("SKS Tersisa", (appState.user.totalSks - appState.user.completedSks).toString(), appState),
              ],
            ),
            const SizedBox(height: 24),

            // Grid menu
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                dashboardCard(context, "Profil", Icons.person, ProfilePage(), appState),
                dashboardCard(context, "Data Kuliah", Icons.book, DataKuliahPage(), appState),
                dashboardCard(context, "Jadwal", Icons.calendar_today, SchedulePage(), appState),
                dashboardCard(context, "Pengaturan", Icons.settings, SettingsPage(), appState),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk Card Dashboard
  Widget dashboardCard(BuildContext context, String title, IconData icon, Widget page, AppState appState) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        decoration: BoxDecoration(
          color: appState.isDarkMode ? Colors.grey[800] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: appState.isDarkMode ? Colors.black26 : Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.blue[600]),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // Widget untuk Card SKS
  Widget sksCard(String title, String value, AppState appState) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: appState.isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: appState.isDarkMode ? Colors.black26 : Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          children: [
            Text(title,
                style: TextStyle(
                  fontSize: 14,
                  color: appState.isDarkMode ? Colors.white70 : Colors.black54,
                )),
            const SizedBox(height: 8),
            Text(value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: appState.isDarkMode ? Colors.white : Colors.black,
                )),
          ],
        ),
      ),
    );
  }
}
