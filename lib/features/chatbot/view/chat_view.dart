import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:zar3a/core/theme/app_colors.dart';
import 'package:zar3a/features/chatbot/view/widgets/chat_input_field.dart';
import 'package:zar3a/features/chatbot/view_model/chat_cubit.dart';
import 'package:zar3a/features/chatbot/view_model/chat_state.dart';
import 'package:zar3a/features/my_plants/data/model/plant_model.dart';

import 'widgets/plant_info_card.dart';
import 'widgets/chat_message_bubble.dart';
import 'widgets/typing_indicator.dart';

class ChatbotView extends StatefulWidget {
  const ChatbotView({super.key, required this.plant});

  final PlantModel plant;

  @override
  State<ChatbotView> createState() => _ChatbotViewState();
}

class _ChatbotViewState extends State<ChatbotView> {
  final TextEditingController messageController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  final List<String> suggestions = [
    'إزاي أعتني بالنبات؟',
    'ما كمية المياه المناسبة؟',
    'هل النبات محتاج تسميد؟',
    'إزاي أحافظ على صحة النبات؟',
  ];

  void sendMessage([String? text]) {
    final message = text ?? messageController.text.trim();

    if (message.trim().isEmpty) return;

    context.read<ChatbotCubit>().sendMessage(message);

    messageController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    PlantInfoCard(plant: widget.plant),

                    const SizedBox(height: 24),

                    BlocBuilder<ChatbotCubit, ChatbotState>(
                      builder: (context, state) {
                        return Column(
                          children: [
                            ...state.messages.map(
                              (message) => ChatMessageBubble(
                                message: message.content,
                                isUser: message.role == 'user',
                              ),
                            ),

                            if (state.status == ChatbotStatus.loading)
                              const TypingIndicator(),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    _buildSuggestions(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            ChatInputField(controller: messageController, onSend: sendMessage),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.background2)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.secondary,
            ),
          ),

          const SizedBox(width: 8),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'المساعد الذكي للنبات',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.secondary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'اسألني أي سؤال عن نباتك',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.background2,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.smart_toy_outlined,
              color: AppColors.primary,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: Text(
            'أسئلة مقترحة',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.secondary,
            ),
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.end,
          children: suggestions.map((question) {
            return InkWell(
              onTap: () => sendMessage(question),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.background2),
                ),
                child: Text(
                  question,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
