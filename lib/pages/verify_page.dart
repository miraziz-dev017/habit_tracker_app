import 'package:flutter/material.dart';
import 'package:habit_tracker_app/pages/register_page.dart';
import 'package:pinput/pinput.dart';
import 'profile_setup_page.dart';

class VerifyPage extends StatefulWidget {
  const VerifyPage({super.key});

  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

class _VerifyPageState extends State<VerifyPage> {
  void complete(String code) async {
    // bu yerda backendga tekshirasan
    await Future.delayed(const Duration(seconds: 1));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RegisterPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D1B2A),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 100),

            const Text(
              "Security First.",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Pinput(
              length: 4,
              onCompleted: complete,
            ),

            const SizedBox(height: 20),

            const Text(
              "Tasdiqlash kodi SMS/Telegramdan keladi",
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}
