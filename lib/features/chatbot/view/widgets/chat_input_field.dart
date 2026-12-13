import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';

class ChatInputField extends StatelessWidget {
  const ChatInputField({
    super.key,
    required this.controller,
    required this.onSend,
    this.onPickImage,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback? onPickImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.background2)),
      ),
      child: Row(
        children: [
          // Camera Button
          IconButton(
            onPressed: onPickImage,
            icon: const Icon(
              Icons.camera_alt_outlined,
              color: AppColors.primary,
              size: 25,
            ),
            tooltip: 'إرفاق صورة',
          ),

          const SizedBox(width: 4),

          // Text Field
          Expanded(
            child: TextField(
              controller: controller,
              textDirection: TextDirection.rtl,
              minLines: 1,
              maxLines: 4,
              onSubmitted: (_) => onSend(),
              decoration: InputDecoration(
                hintText: 'اكتب سؤالك هنا...',
                hintTextDirection: TextDirection.rtl,
                filled: true,
                fillColor: AppColors.background2,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Send Button
          InkWell(
            onTap: onSend,
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.all(13),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.send, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
