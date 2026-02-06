class Habit {
  // ===== FIELDS =====
  final String title;
  final String category;
  bool isDone;

  // ===== CONSTRUCTOR =====
  Habit({
    required this.title,
    required this.category,
    this.isDone = false,
  });

  // ===== TO JSON (save) =====
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "category": category,
      "isDone": isDone,
    };
  }

  // ===== FROM JSON (load) =====
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      title: json["title"] ?? "",
      category: json["category"] ?? "Sog'lik",
      isDone: json["isDone"] ?? false,
    );
  }
}
