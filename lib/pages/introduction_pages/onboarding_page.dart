import 'package:flutter/material.dart';
import 'package:habit_tracker_app/pages/phone_auth_page.dart';
import '../main_page.dart';
import '../main_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final controller = PageController();
  int index = 0;

  final pages = [
    _item(
      Icons.check_circle,
      "Odatlarni kuzating",
      "Har kuni bajarilgan vazifalarni belgilang",
    ),
    _item(
      Icons.bar_chart,
      "Statistikani ko‘ring",
      "Rivojlanishingizni grafikda kuzating",
    ),
    _item(
      Icons.smart_toy,
      "Habit AI yordamchisi",
      "Savollaringizga sun’iy intellekt javob beradi",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: controller,
              onPageChanged: (i) => setState(() => index = i),
              children: pages,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 55),
              ),
              onPressed: () {
                if (index == pages.length - 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const PhoneAuthPage()),
                  );
                } else {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                }
              },
              child: Text(
                index == 2 ? "Boshlash" : "Keyingi",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xffffffff),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  static Widget _item(IconData icon, String title, String sub) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 120, color: Colors.green),
        const SizedBox(height: 30),
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(sub, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
