class ChatModel {
  String id;
  String title;
  List<Map<String, dynamic>> messages;

  ChatModel({
    required this.id,
    required this.title,
    required this.messages,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "messages": messages,
  };

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json["id"],
      title: json["title"],
      messages: List<Map<String, dynamic>>.from(json["messages"]),
    );
  }
}
