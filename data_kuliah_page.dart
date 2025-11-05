import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jadwal Kuliah',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const DataKuliahPage(),
    );
  }
}

class DataKuliahPage extends StatelessWidget {
  const DataKuliahPage({super.key});

  final List<Map<String, String>> jadwalKuliah = const [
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Kuliah Semester Ganjil 2024/2025'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: jadwalKuliah.length,
        itemBuilder: (context, index) {
          final jadwal = jadwalKuliah[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                jadwal['mataKuliah']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                "${jadwal['hari']} | ${jadwal['waktu']} \nKode: ${jadwal['kode']}",
                style: const TextStyle(fontSize: 14),
              ),
            ),
          );
        },
      ),
    );
  }
}
