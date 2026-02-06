import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final firstController = TextEditingController();
  final lastController = TextEditingController();

  Future<void> saveUser() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("firstName", firstController.text.trim());
    await prefs.setString("lastName", lastController.text.trim());

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F2D1F),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 80),

            const CircleAvatar(radius: 60),

            const SizedBox(height: 40),

            TextField(
              controller: firstController,
              decoration: const InputDecoration(
                hintText: "First Name",
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: lastController,
              decoration: const InputDecoration(
                hintText: "Last Name",
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveUser,
                child: const Text("Continue"),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
