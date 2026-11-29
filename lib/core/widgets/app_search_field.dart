
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// حقل بحث موحد للتطبيق. غير الـ hint والـ callbacks حسب كل شاشة.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.onChanged,
    this.hintText = 'ابحث ...',
    this.onFilterPressed,
  });

  final ValueChanged<String> onChanged;
  final String hintText;

  /// لو مش null هيظهر زرار فلترة جنب حقل البحث.
  final VoidCallback? onFilterPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: onChanged,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.text),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.text.withOpacity(0.6)),
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              
              border: OutlineInputBorder(

                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  width: 1,
                  color: AppColors.text.withOpacity(0.3)),
                
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  width: 1,
                  color: AppColors.text.withOpacity(0.3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  width: 1,
                  color: AppColors.primary.withOpacity(0.3)),
              ),
              
            ),
            
          ),
        ),
        if (onFilterPressed != null) ...[
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onFilterPressed,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Icon(Icons.tune, color: AppColors.text.withOpacity(0.7)),
            ),
          ),
        ],
      ],
    );
  }
}
