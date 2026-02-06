import 'package:flutter/material.dart';
import '../models/habit_model.dart';
import '../services/local_service.dart';
import '../services/gemini_service.dart';
import '../widgets/habit_tile.dart';
import '../widgets/quote_card.dart';
import 'add_habit_page.dart';

class HomePage extends StatefulWidget {
  final Function(List<Habit>)? onChanged;

  const HomePage({super.key, this.onChanged});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Habit> habits = [];
  String quote = "";
  bool loadingQuote = true;

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    loadData();
  }

  // ================= LOAD =================
  Future<void> loadData() async {
    habits = await LocalService.loadHabits();

    try {
      quote = await GeminiService.getQuote();
    } catch (_) {
      quote = "Harakatda baraka bor ✨";
    }

    setState(() => loadingQuote = false);
  }

  // ================= REFRESH QUOTE =================
  Future<void> refreshQuote() async {
    setState(() => loadingQuote = true);

    quote = await GeminiService.getQuote();

    setState(() => loadingQuote = false);
  }

  // ================= TOGGLE =================
  void toggleHabit(int index) async {
    habits[index].isDone = !habits[index].isDone;

    await LocalService.saveHabits(habits);

    widget.onChanged?.call(habits);

    setState(() {});
  }

  // ================= PROGRESS =================
  double get progress {
    if (habits.isEmpty) return 0;
    int done = habits.where((e) => e.isDone).length;
    return done / habits.length;
  }

  int get leftTasks => habits.where((e) => !e.isDone).length;

  // ================= ADD HABIT =================
  Future<void> addHabit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddHabitPage()),
    );

    if (result != null) {
      habits.add(result);

      await LocalService.saveHabits(habits);

      widget.onChanged?.call(habits);

      setState(() {});
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // ================= APPBAR =================
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: refreshQuote,
        ),
        title: const Text(
          "Habit Tracker",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          Icon(Icons.notifications),
          SizedBox(width: 15),
        ],
      ),

      // ================= BODY =================
      body: loadingQuote
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ================= QUOTE CARD =================
                  QuoteCard(quote: quote),

                  const SizedBox(height: 18),

                  // ================= PROGRESS CARD =================
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 6,
                          color: Colors.black12,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              "Bugungi natija",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                "${(progress * 100).toInt()}%",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // ⭐ YASHIL PROGRESS BAR
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                            backgroundColor: Colors.grey.shade300,
                            valueColor: const AlwaysStoppedAnimation(
                              Colors.green,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Yana $leftTasks ta vazifa qoldi",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ================= HABITS =================
                  Expanded(
                    child: ListView.builder(
                      itemCount: habits.length,
                      itemBuilder: (context, index) {
                        return HabitTile(
                          habit: habits[index],
                          onTap: () => toggleHabit(index),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
