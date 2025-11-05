import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../widgets/app_bar_widget.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBarWidget(title: "Pengaturan", onBack: () => Navigator.pop(context)),
      backgroundColor: appState.isDarkMode ? Colors.grey[900] : Colors.grey[100],
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              value: appState.isDarkMode,
              onChanged: (_) => appState.toggleDarkMode(),
              title: Text("Mode Gelap"),
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Keluar"),
              onTap: () {
                appState.logout();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}
