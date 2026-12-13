import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zar3a/features/chatbot/data/model/chat_message_model.dart';
import 'package:zar3a/features/chatbot/data/repository/chat_repository.dart';
import 'package:zar3a/features/chatbot/view_model/chat_state.dart';

class ChatbotCubit extends Cubit<ChatbotState> {
  final ChatbotRepository repository;
  final Map<String, dynamic> plantData;

  ChatbotCubit({required this.repository, required this.plantData})
    : super(const ChatbotState());

  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    final userMessage = ChatMessageModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      content: message.trim(),
      role: MessageRole.user,
      createdAt: DateTime.now(),
    );

    final messages = [...state.messages, userMessage];

    emit(state.copyWith(messages: messages, status: ChatbotStatus.loading));

    try {
      final reply = await repository.sendMessage(
        message: message.trim(),
        plantData: plantData,
      );

      final assistantMessage = ChatMessageModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        content: reply,
        role: MessageRole.assistant,
        createdAt: DateTime.now(),
      );

      emit(
        state.copyWith(
          messages: [...messages, assistantMessage],
          status: ChatbotStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChatbotStatus.failure,
          errorMessage: 'حدث خطأ أثناء إرسال الرسالة',
        ),
      );
    }
  }
}
