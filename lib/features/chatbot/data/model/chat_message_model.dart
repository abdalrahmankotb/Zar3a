enum MessageRole {
  user,
  assistant,
}

class ChatMessageModel {
  final String id;
  final String content;
  final MessageRole role;
  final DateTime createdAt;

  const ChatMessageModel({
    required this.id,
    required this.content,
    required this.role,
    required this.createdAt,
  });

  bool get isUser => role == MessageRole.user;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'].toString(),
      content: json['content'],
      role: json['role'] == 'user'
          ? MessageRole.user
          : MessageRole.assistant,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}