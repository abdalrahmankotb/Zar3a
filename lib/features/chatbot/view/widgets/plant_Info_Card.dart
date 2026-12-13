import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';
import 'package:zar3a/features/my_plants/data/model/plant_model.dart';

class PlantInfoCard extends StatelessWidget {
  const PlantInfoCard({
    super.key,
    required this.plant,
  });

  final PlantModel plant;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 75,
              height: 75,
              color: AppColors.background,
              child: plant.imageUrl != null &&
                      plant.imageUrl!.isNotEmpty
                  ? Image.network(
                      plant.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return const Icon(
                          Icons.local_florist,
                          size: 35,
                          color: AppColors.primary,
                        );
                      },
                    )
                  : const Icon(
                      Icons.local_florist,
                      size: 35,
                      color: AppColors.primary,
                    ),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'نتحدث الآن عن نباتك',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  plant.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    plant.needsCare
                        ? 'يحتاج إلى رعاية'
                        : 'حالة الرعاية جيدة',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}