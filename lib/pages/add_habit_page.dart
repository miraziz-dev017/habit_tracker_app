import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class AddHabitPage extends StatefulWidget {
  const AddHabitPage({super.key});

  @override
  State<AddHabitPage> createState() => _AddHabitPageState();
}

class _AddHabitPageState extends State<AddHabitPage> {
  final TextEditingController controller = TextEditingController();

  String selectedRepeat = "Har kuni";
  String selectedCategory = "Sog'lik";

  // ================= SAVE FUNCTION (MUHIM) =================
  void saveHabit() {
    if (controller.text.trim().isEmpty) return;

    final habit = Habit(
      title: controller.text.trim(),
      category: selectedCategory,
    );

    Navigator.pop(context, habit);
  }

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Yangi odat",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,

        // 🔥 CHECK BUTTON (ENDI ISHLAYDI)
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.green),
            onPressed: saveHabit,
          ),
        ],
      ),

      // ================= BODY =================
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Yangi odat qo'shish",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            const Text(
              "O'zingizni yaxshilashni bugundan boshlang",
              style: TextStyle(color: Colors.green),
            ),

            const SizedBox(height: 24),

            // ===== NAME =====
            const Text("Odat nomi"),

            const SizedBox(height: 8),

            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Odat nomini kiriting",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ===== REPEAT =====
            const Text("Takrorlanish"),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                chip("Har kuni"),
                chip("Haftada 3 kun"),
                chip("Ish kunlari"),
                chip("Dam olish kunlari"),
              ],
            ),

            const SizedBox(height: 24),

            // ===== CATEGORY =====
            const Text("Kategoriya"),

            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.6,
              children: [
                categoryCard(Icons.fitness_center, "Sport"),
                categoryCard(Icons.menu_book, "O'qish"),
                categoryCard(Icons.eco, "Sog'lik"),
                categoryCard(Icons.psychology, "Ruhiyat"),
              ],
            ),

            const Spacer(),

            // ===== SAVE BUTTON =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveHabit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Saqlash",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Color(0xffffffff),
                    fontSize: 20
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ================= CHIP =================

  Widget chip(String text) {
    bool selected = selectedRepeat == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRepeat = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.green : Colors.green.shade50,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.green,
          ),
        ),
      ),
    );
  }

  // ================= CATEGORY CARD =================

  Widget categoryCard(IconData icon, String title) {
    bool selected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? Colors.green.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? Colors.green : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: selected ? Colors.green : Colors.grey.shade100,
              child: Icon(
                icon,
                color: selected ? Colors.white : Colors.green,
              ),
            ),
            const SizedBox(width: 10),
            Text(title),
          ],
        ),
      ),
    );
  }
}
