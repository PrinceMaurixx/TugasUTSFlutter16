import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'dashboard_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({Key? key}) : super(key: key);

  final TextEditingController npmController = TextEditingController(text: '23670016');
  final TextEditingController passwordController = TextEditingController(text: '05052005');

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      backgroundColor: appState.isDarkMode ? Colors.grey[900] : Colors.grey[100],
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 48,
                backgroundColor: Colors.blue[600],
                child: Icon(Icons.lock, size: 48, color: Colors.white),
              ),
              SizedBox(height: 16),
              Text('LOGIN AKUN', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 8),
              Text('Akses portal akademik Anda dengan mudah.', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 40),
              TextField(
                controller: npmController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: 'NPM/Username',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: appState.isDarkMode ? Colors.grey[800] : Colors.white,
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  labelText: 'Password',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: appState.isDarkMode ? Colors.grey[800] : Colors.white,
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.blue[600],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (npmController.text == '23670016' && passwordController.text == '05052005') {
                    appState.login();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DashboardPage()));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('NPM atau Password salah!')),
                    );
                  }
                },
                child: Text('MASUK SEKARANG', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 10),
              Text('v1.4.0 - Dark Mode Aktif', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 20),
              Switch(
                value: appState.isDarkMode,
                onChanged: (_) => appState.toggleDarkMode(),
                activeColor: Colors.green,
              )
            ],
          ),
        ),
      ),
    );
  }
}
