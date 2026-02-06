import 'package:flutter/material.dart';

import 'home_page.dart';
import 'stats_page.dart';
import 'ai_page.dart';
import 'profile_page.dart';
import 'add_habit_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  // ⭐ 4 ta page
  final List<Widget> pages = [
    const HomePage(),
    StatsPage(habits: const []),
    const AiPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],

      // ================= FAB =================
      // faqat Home va Stats da chiqadi
      floatingActionButton: index <= 1
          ? FloatingActionButton(
        backgroundColor: Colors.green,
        elevation: 4,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddHabitPage(),
            ),
          );
        },
      )
          : null,

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Asosiy",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Statistika",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_toy),
            label: "Habit AI",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
