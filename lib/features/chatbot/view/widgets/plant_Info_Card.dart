import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';
import 'package:zar3a/core/theme/app_text_styles.dart';
import 'package:zar3a/features/my_plants/data/model/plant_model.dart';

class PlantInfoCard extends StatelessWidget {
  const PlantInfoCard({super.key, required this.plant});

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
        textDirection: TextDirection.rtl,
        children: [
          // Plant Image - Right Side
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              plant.imageUrl ?? 'assets/photos/logo.png',
              width: 75,
              height: 75,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          // Plant Information - Right Aligned
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    plant.name,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.h3.copyWith(
                      color: AppColors.background,
                    ),
                  ),
                ),

                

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
                    plant.needsCare ? 'يحتاج إلى رعاية' : 'حالة الرعاية جيدة',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 11, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 14),

          // Chatbot Image - Left Side
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              'assets/photos/chatbot.png',
              width: 75,
              height: 75,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
