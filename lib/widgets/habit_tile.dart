import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTap;

  const HabitTile({
    super.key,
    required this.habit,
    required this.onTap,
  });

  IconData getIcon() {
    switch (habit.category) {
      case "Sport":
        return Icons.fitness_center;
      case "O'qish":
        return Icons.menu_book;
      case "Sog'lik":
        return Icons.eco;
      case "Ruhiyat":
        return Icons.psychology;
      default:
        return Icons.check;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              blurRadius: 6,
              color: Colors.black.withOpacity(0.05),
            )
          ],
        ),
        child: Row(
          children: [

            // ICON
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.green.shade50,
              child: Icon(
                getIcon(),
                color: Colors.green,
              ),
            ),

            const SizedBox(width: 14),

            // TITLE
            Expanded(
              child: Text(
                habit.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // CUSTOM CHECK
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                habit.isDone ? Colors.green : Colors.transparent,
                border: Border.all(
                  color: Colors.green,
                  width: 2,
                ),
              ),
              child: habit.isDone
                  ? const Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
