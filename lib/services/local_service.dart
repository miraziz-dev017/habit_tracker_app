import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit_model.dart';

class LocalService {

  // ================= HABITS =================

  static const String key = "habits";

  static Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();

    final data =
    habits.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList(key, data);
  }

  static Future<List<Habit>> loadHabits() async {
    final prefs = await SharedPreferences.getInstance();

    final list = prefs.getStringList(key) ?? [];

    return list
        .map((e) => Habit.fromJson(jsonDecode(e)))
        .toList();
  }

  // ================= DAILY QUOTE =================

  static const quoteKey = "daily_quote";
  static const dateKey = "quote_date";

  static Future<void> saveQuote(String quote) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(quoteKey, quote);
    await prefs.setString(dateKey, DateTime.now().toString());
  }

  static Future<String?> loadTodayQuote() async {
    final prefs = await SharedPreferences.getInstance();

    final savedDate = prefs.getString(dateKey);
    final savedQuote = prefs.getString(quoteKey);

    if (savedDate == null || savedQuote == null) return null;

    final today = DateTime.now().day;
    final old = DateTime.parse(savedDate).day;

    if (today == old) {
      return savedQuote;
    }

    return null;
  }
}
