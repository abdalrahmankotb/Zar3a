enum PlantPlacement { indoor, outdoor }

class PlantModel {
  const PlantModel({
    required this.id,
    required this.name,
    required this.category,
    required this.placement,
    required this.lastCare,
    this.needsCare = false,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String category;
  final PlantPlacement placement;
  final String lastCare;
  final bool needsCare;
  final String? imageUrl;
}
