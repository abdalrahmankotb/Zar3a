import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class PlantsHeaderWidget extends StatelessWidget {
  const PlantsHeaderWidget({super.key, required this.onAddPressed});

  final VoidCallback onAddPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'نباتاتي',
            style: AppTextStyles.h1.copyWith(color: AppColors.secondary),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: onAddPressed,
          icon: const Icon(Icons.add, color: Colors.white),
          label: Text('إضافة نبات', style: AppTextStyles.bodyMediumBold.copyWith(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
        ),
      ],
    );
  }
}
