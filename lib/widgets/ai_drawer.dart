import 'package:flutter/material.dart';
import '../../models/chat_model.dart';

class AiDrawer extends StatelessWidget {
  final List<ChatModel> chats;
  final Function(ChatModel) onSelect;
  final Function(ChatModel) onDelete;
  final Function(ChatModel) onRename;
  final VoidCallback onNewChat;

  const AiDrawer({
    super.key,
    required this.chats,
    required this.onSelect,
    required this.onDelete,
    required this.onRename,
    required this.onNewChat,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [

          const DrawerHeader(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "Habit AI Chats",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          /// NEW CHAT
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text("Yangi chat"),
            onTap: onNewChat,
          ),

          const Divider(),

          /// HISTORY
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (_, i) {
                final chat = chats[i];

                return ListTile(
                  title: Text(chat.title),
                  onTap: () => onSelect(chat),

                  trailing: PopupMenuButton(
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: "rename",
                        child: Text("Nomini o'zgartirish"),
                      ),
                      const PopupMenuItem(
                        value: "delete",
                        child: Text("O'chirish"),
                      ),
                    ],
                    onSelected: (v) {
                      if (v == "delete") onDelete(chat);
                      if (v == "rename") onRename(chat);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
