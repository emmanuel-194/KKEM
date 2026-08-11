import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/demande_screen.dart';
import 'screens/admin_dashboard_screen.dart';

void main() {
  runApp(const MenageKgdApp());
}

class MenageKgdApp extends StatelessWidget {
  const MenageKgdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ménage KGD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const MainAuthFlow(),
    );
  }
}

class MainAuthFlow extends StatefulWidget {
  const MainAuthFlow({super.key});

  @override
  State<MainAuthFlow> createState() => _MainAuthFlowState();
}

class _MainAuthFlowState extends State<MainAuthFlow> {
  bool _isLoggedIn = false;
  String _userRole = 'CLIENT';

  void _login(String role) {
    setState(() {
      _isLoggedIn = true;
      _userRole = role;
    });
  }

  void _logout() {
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoggedIn) {
      return LoginScreen(onLoginSuccess: _login);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _userRole == 'ADMIN'
              ? 'Ménage KGD - Administration'
              : 'Ménage KGD - Client',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Déconnexion',
          ),
        ],
      ),
      body: _userRole == 'ADMIN'
          ? const AdminDashboardScreen()
          : const DemandeScreen(),
    );
  }
}
