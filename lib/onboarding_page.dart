import 'package:flutter/material.dart';
import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: [
          _page(
            context,
            Icons.account_balance_wallet,
            'Track Your Money',
            'บันทึกรายรับรายจ่ายง่าย ๆ',
          ),
          _page(
            context,
            Icons.bar_chart,
            'See Overview',
            'ดูภาพรวมการเงินของคุณ',
          ),
          _page(
            context,
            Icons.lock,
            'Get Started',
            'เริ่มใช้งานได้ทันที',
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _page(
    BuildContext context,
    IconData icon,
    String title,
    String desc, {
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 120),
          const SizedBox(height: 40),
          Text(title,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(desc, textAlign: TextAlign.center),
          if (isLast) ...[
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                );
              },
              child: const Text('Start'),
            ),
          ]
        ],
      ),
    );
  }
}
