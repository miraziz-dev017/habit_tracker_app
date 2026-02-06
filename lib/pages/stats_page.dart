import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class StatsPage extends StatelessWidget {
  final List<Habit> habits;

  StatsPage({super.key, required this.habits});

  // ===== CALCULATIONS =====

  int get done => habits.where((e) => e.isDone).length;

  int get total => habits.length;

  double get percent => total == 0 ? 0 : done / total;

  // fake weekly data (keyin real qilamiz)
  final List<double> weekly = [0.9, 0.5, 1, 0.4, 0.8, 0.1, 0.2];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              // ===== HEADER =====
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Sizning natijalaringiz",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ===== TOP CARDS =====
              Row(
                children: [
                  _statCard(
                    title: "Haftalik seriya",
                    value: "5 kun",
                    icon: Icons.local_fire_department,
                  ),
                  const SizedBox(width: 12),
                  _statCard(
                    title: "Bajarilgan",
                    value: "$done",
                    icon: Icons.check_circle,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ===== WEEKLY ACTIVITY =====
              const Text(
                "Haftalik faollik",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  7,
                  (i) => _bar(weekly[i]),
                ),
              ),

              const SizedBox(height: 30),

              // ===== WEEKLY GOAL =====
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Haftalik maqsad",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: percent,
                      minHeight: 8,
                      color: Colors.green,
                      backgroundColor: Colors.white,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "${done}/${total} kun",
                      style: const TextStyle(color: Colors.green),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ===== HISTORY =====
              const Text(
                "O'tgan kunlar",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              _historyCard(
                title: "Kecha, Payshanba",
                subtitle: "6/6 odatlar bajarildi",
              ),

              const SizedBox(height: 12),

              _historyCard(
                title: "Chorshanba",
                subtitle: "5/6 odatlar bajarildi",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= WIDGETS =================

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.green),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar(double height) {
    return Column(
      children: [
        Container(
          width: 20,
          height: 60 * height + 20,
          decoration: BoxDecoration(
            color: height > 0.5 ? Colors.green : Colors.green.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 6),
      ],
    );
  }

  Widget _historyCard({
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.show_chart, color: Colors.green),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(subtitle, style: const TextStyle(color: Colors.green)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text("Batafsil"),
          ),
        ],
      ),
    );
  }
}
