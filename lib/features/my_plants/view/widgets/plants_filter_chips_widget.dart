import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../view_model/plants_state.dart';

class PlantsFilterChipsWidget extends StatelessWidget {
  const PlantsFilterChipsWidget({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.onFilterPressed,
  });

  final PlantsFilter selected;
  final ValueChanged<PlantsFilter> onSelected;
  final VoidCallback onFilterPressed;

  static const _labels = {
    PlantsFilter.all: 'الكل',
    PlantsFilter.indoor: 'منزلية',
    PlantsFilter.outdoor: 'خارجية',
  };

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final entry in _labels.entries) ...[
                  _Chip(
                    label: entry.value,
                    active: entry.key == selected,
                    onTap: () => onSelected(entry.key),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: onFilterPressed,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.tune),
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.secondary : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.text, width: 1),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodyMediumBold.copyWith(
            color: active ? Colors.white : AppColors.text,
          ),
        ),
      ),
    );
  }
}
