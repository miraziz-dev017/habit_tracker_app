import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_model.dart';

class ChatStorageService {
  static const _key = "chat_history";

  static Future<void> saveChats(List<ChatModel> chats) async {
    final prefs = await SharedPreferences.getInstance();

    final list =
    chats.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList(_key, list);
  }

  static Future<List<ChatModel>> loadChats() async {
    final prefs = await SharedPreferences.getInstance();

    final list = prefs.getStringList(_key) ?? [];

    return list
        .map((e) => ChatModel.fromJson(jsonDecode(e)))
        .toList();
  }
}
