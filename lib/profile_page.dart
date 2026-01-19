import 'package:flutter/material.dart';
import 'login_page.dart';
import 'main.dart';

// AI-ASSISTED: หน้า Profile แสดง email + Dark Mode + Logout
class ProfilePage extends StatelessWidget {
  final String email;

  const ProfilePage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final isDark = themeNotifier.value == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.email),
              title: Text(email), // ✅ email จาก login จริง
            ),
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: isDark,
              onChanged: (value) {
                // AI-ASSISTED: เปลี่ยน ThemeMode ทั้งแอป
                themeNotifier.value =
                    value ? ThemeMode.dark : ThemeMode.light;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // AI-ASSISTED: Logout และล้าง navigation stack
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
