import 'package:flutter/material.dart';
import 'screens/profile_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatefulWidget {
  const ProfileCardApp({super.key});

  @override
  State<ProfileCardApp> createState() => _ProfileCardAppState();
}

class _ProfileCardAppState extends State<ProfileCardApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profile Card App'),
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                setState(() {
                  if (value == 'Terang') _themeMode = ThemeMode.light;
                  if (value == 'Gelap') _themeMode = ThemeMode.dark;
                  if (value == 'Sistem') _themeMode = ThemeMode.system;
                });
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'Terang', child: Text('Mode Terang')),
                const PopupMenuItem(value: 'Gelap', child: Text('Mode Gelap')),
                const PopupMenuItem(value: 'Sistem', child: Text('Ikuti Sistem')),
              ],
            ),
          ],
        ),
        body: const ProfilePage(),
      ),
    );
  }
}
