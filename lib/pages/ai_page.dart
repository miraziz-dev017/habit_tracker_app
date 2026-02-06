import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPageState();
}

class _AiPageState extends State<AiPage> {
  final controller = TextEditingController();
  final scrollController = ScrollController();
  final picker = ImagePicker();

  final String apiKey =
      "AIzaSyBcTe5xgOna_Vz8sVL0QDAY0pdpd_b9A-g"; // ⭐ shu yerga qo'y

  bool loading = false;
  File? selectedImage;

  /// ================= CHAT DATA =================
  List<Map<String, dynamic>> messages = [];

  List<Map<String, dynamic>> chats = [];
  int currentIndex = 0;

  /// =================================================
  /// INIT
  /// =================================================

  @override
  void initState() {
    super.initState();
    loadChats();
  }

  /// =================================================
  /// STORAGE
  /// =================================================

  Future<void> loadChats() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("ai_chats");

    if (data != null) {
      chats = List<Map<String, dynamic>>.from(jsonDecode(data));
    }

    if (chats.isEmpty) {
      newChat();
    } else {
      messages = List<Map<String, dynamic>>.from(chats[0]["messages"]);
    }

    setState(() {});
  }

  Future<void> saveChats() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("ai_chats", jsonEncode(chats));
  }

  /// =================================================
  /// NEW CHAT
  /// =================================================

  void newChat() {
    chats.insert(0, {"title": "Yangi chat", "messages": []});

    currentIndex = 0;
    messages = [];

    saveChats();
    Navigator.pop(context);
    setState(() {});
  }

  /// =================================================
  /// DELETE
  /// =================================================

  void deleteChat(int i) {
    chats.removeAt(i);

    if (chats.isEmpty) {
      newChat();
    } else {
      currentIndex = 0;
      messages = List<Map<String, dynamic>>.from(chats[0]["messages"]);
    }

    saveChats();
    setState(() {});
  }

  /// =================================================
  /// RENAME
  /// =================================================

  void renameChat(int i) async {
    final c = TextEditingController(text: chats[i]["title"]);

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Nomini o'zgartirish"),
        content: TextField(controller: c),
        actions: [
          TextButton(
            onPressed: () {
              chats[i]["title"] = c.text;
              saveChats();
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("Saqlash"),
          ),
        ],
      ),
    );
  }

  /// =================================================
  /// IMAGE
  /// =================================================

  Future<void> pickImage() async {
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      selectedImage = File(file.path);
      setState(() {});
    }
  }

  /// =================================================
  /// ASK AI
  /// =================================================

  Future<void> askAI() async {
    final text = controller.text.trim();
    if (text.isEmpty && selectedImage == null) return;

    messages.add({
      "text": text,
      "image": selectedImage?.path,
      "isUser": true,
    });

    final imageToSend = selectedImage;

    controller.clear();
    selectedImage = null;

    setState(() => loading = true);
    scrollDown();

    try {
      /// ⭐⭐⭐ O'ZBEKCHA MAJBUR ⭐⭐⭐
      String prompt =
          "Savolga faqat O'ZBEK TILIDA javob ber. Qisqa va aniq yoz.\n\n$text";

      String? base64Image;

      if (imageToSend != null) {
        base64Image = base64Encode(await imageToSend.readAsBytes());
      }

      final body = {
        "contents": [
          {
            "parts": [
              {"text": prompt},
              if (base64Image != null)
                {
                  "inline_data": {
                    "mime_type": "image/jpeg",
                    "data": base64Image,
                  },
                },
            ],
          },
        ],
      };

      final response = await http.post(
        Uri.parse(
          "https://generativelanguage.googleapis.com/v1/models/gemini-2.5-flash:generateContent?key=$apiKey",
        ),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      String answer = "Javob yo‘q";

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        answer = data["candidates"][0]["content"]["parts"][0]["text"];
      }

      messages.add({
        "text": answer,
        "isUser": false,
      });

      chats[currentIndex]["messages"] = messages;
      saveChats();
    } catch (e) {
      messages.add({"text": "Xato: $e", "isUser": false});
    }

    setState(() => loading = false);
    scrollDown();
  }

  /// =================================================
  /// SCROLL
  /// =================================================

  void scrollDown() {
    Future.delayed(const Duration(milliseconds: 200), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent + 200,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  /// =================================================
  /// UI
  /// =================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Habit AI 🤖",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
      ),

      /// ================= DRAWER =================
      drawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text("Chat history", style: TextStyle(fontSize: 20)),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.add),
              title: const Text("Yangi chat"),
              onTap: newChat,
            ),

            const Divider(),

            Expanded(
              child: ListView.builder(
                itemCount: chats.length,
                itemBuilder: (_, i) {
                  return ListTile(
                    title: Text(chats[i]["title"]),
                    onTap: () {
                      currentIndex = i;
                      messages = List<Map<String, dynamic>>.from(
                        chats[i]["messages"],
                      );
                      Navigator.pop(context);
                      setState(() {});
                    },
                    trailing: PopupMenuButton(
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 0, child: Text("Rename")),
                        PopupMenuItem(value: 1, child: Text("Delete")),
                      ],
                      onSelected: (v) {
                        if (v == 0) renameChat(i);
                        if (v == 1) deleteChat(i);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// ================= BODY =================
      body: Column(
        children: [
          /// CHAT LIST
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                final isUser = msg["isUser"];

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.green : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      msg["text"],
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (loading) const CircularProgressIndicator(),

          /// INPUT
          Container(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                IconButton(icon: const Icon(Icons.add), onPressed: pickImage),

                Expanded(
                  child: TextField(
                    controller: controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => askAI(),
                    decoration: InputDecoration(
                      hintText: "Ask anything",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: askAI,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
