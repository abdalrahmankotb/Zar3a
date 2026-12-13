import 'package:zar3a/features/chatbot/data/model/chat_message_model.dart';


enum ChatbotStatus {
  initial,
  loading,
  success,
  failure,
}

class ChatbotState {
  final List<ChatMessageModel> messages;
  final ChatbotStatus status;
  final String? errorMessage;

  const ChatbotState({
    this.messages = const [],
    this.status = ChatbotStatus.initial,
    this.errorMessage,
  });

  ChatbotState copyWith({
    List<ChatMessageModel>? messages,
    ChatbotStatus? status,
    String? errorMessage,
  }) {
    return ChatbotState(
      messages: messages ?? this.messages,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}