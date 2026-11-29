import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/model/plant_model.dart';

class PlantCardWidget extends StatelessWidget {
  const PlantCardWidget({super.key, required this.plant, this.onMenuPressed});

  final PlantModel plant;
  final VoidCallback? onMenuPressed;

  @override
  Widget build(BuildContext context) {
    final isIndoor = plant.placement == PlantPlacement.indoor;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.text.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: plant.imageUrl == null
                      ? Container(
                          color: AppColors.primary.withValues(alpha: 0.25),
                          child: const Icon(Icons.local_florist, size: 40, color: AppColors.secondary),
                        )
                      : Image.network(plant.imageUrl!, fit: BoxFit.cover),
                ),
                PositionedDirectional(
                  top: 6,
                  start: 6,
                  child: _Badge(
                    text: plant.needsCare ? 'بحاجة لعناية' : 'صحي',
                    color: plant.needsCare ? Colors.red.shade100 : AppColors.primary.withValues(alpha: 0.5),
                    textColor: plant.needsCare ? Colors.red.shade800 : AppColors.secondary,
                  ),
                ),
                PositionedDirectional(
                  bottom: 6,
                  start: 6,
                  child: _Badge(
                    text: isIndoor ? 'منزلي' : 'خارجي',
                    icon: isIndoor ? Icons.home : Icons.wb_sunny_outlined,
                    color: Colors.white.withValues(alpha: 0.85),
                    textColor: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(plant.name, style: AppTextStyles.bodyLargeBold.copyWith(color: AppColors.text)),
              ),
              GestureDetector(
                onTap: onMenuPressed,
                child: const Icon(Icons.more_vert, size: 20),
              ),
            ],
          ),
          Text(
            '${plant.category} - ${isIndoor ? 'داخلي' : 'خارجية'}',
            style: AppTextStyles.caption.copyWith(color: AppColors.text),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.calendar_month, size: 14),
              const SizedBox(width: 4),
              Text('اخر عناية : ${plant.lastCare}',
                  style: AppTextStyles.caption.copyWith(color: AppColors.text)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.color, required this.textColor, this.icon});

  final String text;
  final Color color;
  final Color textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 12, color: textColor), const SizedBox(width: 3)],
          Text(text, style: AppTextStyles.captionBold.copyWith(color: textColor)),
        ],
      ),
    );
  }
}
