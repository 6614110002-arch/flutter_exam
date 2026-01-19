import 'package:flutter/material.dart';
import 'login_page.dart';

// AI-ASSISTED: ใช้ ValueNotifier เพื่อควบคุม Dark Mode ทั้งแอป
ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier(ThemeMode.light);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeNotifier,
      builder: (context, ThemeMode mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Personal Finance App',
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: mode,
          home: const LoginPage(),
        );
      },
    );
  }
}
