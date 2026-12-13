import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'package:zar3a/core/theme/app_colors.dart';
import 'package:zar3a/core/utils/image_packer.dart';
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

  XFile? selectedImage;

  final List<String> suggestions = [
    'إزاي أعتني بالنبات؟',
    'ما كمية المياه المناسبة؟',
    'هل النبات محتاج تسميد؟',
    'إزاي أحافظ على صحة النبات؟',
  ];

  // اختيار صورة النبات
  Future<void> selectImage() async {
    try {
      final image = await ImagePickerUtils.showImageOptions(context);

      if (image != null && mounted) {
        setState(() {
          selectedImage = image;
        });

        debugPrint('Selected Image Path: ${image.path}');

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم اختيار الصورة بنجاح ✅')),
        );
      }
    } catch (e) {
      debugPrint('Image Picker Error: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ أثناء اختيار الصورة: $e')),
      );
    }
  }

  // حذف الصورة
  void removeSelectedImage() {
    setState(() {
      selectedImage = null;
    });
  }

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
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.secondary,
          ),
        ),
        title: const Column(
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
        titleSpacing: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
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

            // معاينة الصورة المختارة
            if (selectedImage != null) _buildImagePreview(),

            // Input Field
            ChatInputField(
              controller: messageController,
              onSend: sendMessage,
              onPickImage: selectImage,
            ),
          ],
        ),
      ),
    );
  }

  // معاينة الصورة قبل الإرسال
  Widget _buildImagePreview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.background2)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(selectedImage!.path),
              width: 75,
              height: 75,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Text(
              'تم اختيار صورة النبات',
              style: TextStyle(
                color: AppColors.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          IconButton(
            onPressed: removeSelectedImage,
            icon: const Icon(Icons.close, color: Colors.red),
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
