import 'package:material_ui/material_ui.dart';

import '../../data/model/plant_model.dart';
import 'plant_card_widget.dart';

class PlantsGridWidget extends StatelessWidget {
  const PlantsGridWidget({super.key, required this.plants});

  final List<PlantModel> plants;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      itemCount: plants.length,
      // يتكيف مع عرض الشاشة: عمودين على الموبايلات المعتادة وأكثر في العريضة
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (_, i) => PlantCardWidget(plant: plants[i]),
    );
  }
}
