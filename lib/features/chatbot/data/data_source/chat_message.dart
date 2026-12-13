// import 'package:supabase_flutter/supabase_flutter.dart';

// class ChatbotRemoteDataSource {
//   final SupabaseClient supabaseClient;

//   ChatbotRemoteDataSource(this.supabaseClient);

//   Future<String> sendMessage({
//     required String message,
//     required Map<String, dynamic> plantData,
//   }) async {
//     final response = await supabaseClient.functions.invoke(
//       'plant-chat',
//       body: {
//         'message': message,
//         'plant': plantData,
//       },
//     );

//     if (response.status != 200) {
//       throw Exception('Failed to send message');
//     }

//     return response.data['reply'] as String;
//   }
// }
import 'dart:math';

class ChatbotMockSource {
  final Random _random = Random();

  Future<String> sendMessage({
    required String message,
    required Map<String, dynamic> plantData,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    final responses = [
      'احرص على ري النبات بانتظام، وتجنب زيادة كمية المياه.',
      'يفضل توفير إضاءة مناسبة للنبات حسب نوعه.',
      'أنصحك بفحص الأوراق باستمرار للتأكد من عدم وجود أمراض.',
      'يمكنك استخدام سماد مناسب لنوع النبات لتحسين نموه.',
      'تأكد من أن التربة جيدة التصريف لتجنب تعفن الجذور.',
    ];

    return responses[_random.nextInt(responses.length)];
  }
}