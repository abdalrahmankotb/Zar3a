import 'package:zar3a/features/chatbot/data/data_source/chat_message.dart';

class ChatbotRepository {
  //final ChatbotRemoteDataSource remoteDataSource;
  final ChatbotMockSource remoteDataSource;
  

  ChatbotRepository(this.remoteDataSource);

  Future<String> sendMessage({
    required String message,
    required Map<String, dynamic> plantData,
  }) async {
    try {
      return await remoteDataSource.sendMessage(
        message: message,
        plantData: plantData,
      );
    } catch (e) {
      throw Exception('Chatbot Repository Error: $e');
    }
  }
}
