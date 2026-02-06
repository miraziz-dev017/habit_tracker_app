import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {

  // ⭐ O'ZINGNI API KEY
  static const String apiKey = "AIzaSyBcTe5xgOna_Vz8sVL0QDAY0pdpd_b9A-g";

  // ================= DAILY QUOTE =================
  static Future<String> getQuote() async {
    try {
      final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1/models/gemini-2.5-flash:generateContent?key=$apiKey",
      );

      final body = {
        "contents": [
          {
            "parts": [
              {
                "text":
                "Mashhur insondan qisqa motivatsion iqtibos yoz. Faqat o'zbek tilida. Format: \"Matn — Muallif\""
              }
            ]
          }
        ]
      };

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["candidates"][0]["content"]["parts"][0]["text"];
      } else {
        return "Bugun ham oldinga intil! — Motivatsiya";
      }
    } catch (e) {
      return "Harakatda barakat bor — O‘zbek maqoli";
    }
  }

  // ================= SEEDED QUOTE (refresh uchun) =================
  static Future<String> getQuoteWithSeed(int seed) async {
    try {
      final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1/models/gemini-2.5-flash:generateContent?key=$apiKey",
      );

      final body = {
        "contents": [
          {
            "parts": [
              {
                "text":
                "Seed: $seed. Yangi, boshqacha motivatsion iqtibos yoz. Faqat o'zbek tilida."
              }
            ]
          }
        ]
      };

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["candidates"][0]["content"]["parts"][0]["text"];
      } else {
        return "Harakat qil, to‘xtama!";
      }
    } catch (_) {
      return "Orzularing uchun kurash!";
    }
  }
}
