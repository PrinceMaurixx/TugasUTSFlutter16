import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../widgets/app_bar_widget.dart';

class SchedulePage extends StatelessWidget {
  SchedulePage({Key? key}) : super(key: key);

  final List<Map<String, String>> schedule = [
    {
      "hari": "Senin",
      "waktu": "13:00 - 15:00",
      "kode": "GU 401",
      "mataKuliah": "Mobile Programming"
    },
    {
      "hari": "Selasa",
      "waktu": "10:50 - 12:50",
      "kode": "GP 608",
      "mataKuliah": "Sistem Cerdas"
    },
    {
      "hari": "Rabu",
      "waktu": "10:00 - 12:00",
      "kode": "GP 401",
      "mataKuliah": "Sistem Informasi Geografis"
    },
    {
      "hari": "Kamis",
      "waktu": "09:10 - 11:10",
      "kode": "GP 609",
      "mataKuliah": "Wireless Networking"
    },
    {
      "hari": "Jumat",
      "waktu": "13:00 - 15:00",
      "kode": "GU 402",
      "mataKuliah": "Rekayasa Perangkat Lunak"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBarWidget(title: "Jadwal Kuliah", onBack: () => Navigator.pop(context)),
      backgroundColor: appState.isDarkMode ? Colors.grey[900] : Colors.grey[100],
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: schedule.length,
        itemBuilder: (context, index) {
          final s = schedule[index];
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            color: appState.isDarkMode ? Colors.grey[800] : Colors.white,
            child: ListTile(
              title: Text("${s["mataKuliah"]}"),
              subtitle: Text("${s["hari"]} • ${s["waktu"]}"),
              trailing: Text("${s["kode"]}", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }
}
